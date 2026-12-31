import test from 'node:test';
import assert from 'node:assert/strict';
import { DatabaseSync } from 'node:sqlite';
import { createSessionCookie } from '../functions/_lib/auth.js';
import * as comments from '../functions/api/comments.js';
import * as moderation from '../functions/api/admin/comments.js';
import * as reports from '../functions/api/reports.js';

// Isolated SQLite fixture. Requests use the production handlers and signed sessions.
function fixture() {
  const sqlite = new DatabaseSync(':memory:');
  sqlite.exec(`
    CREATE TABLE users(id TEXT PRIMARY KEY,name TEXT,email TEXT,role TEXT,is_banned INTEGER DEFAULT 0,email_verified_at TEXT,session_version INTEGER DEFAULT 1);
    CREATE TABLE user_roles(user_id TEXT,role TEXT);
    CREATE TABLE business_profiles(user_id TEXT);
    CREATE TABLE content_items(id TEXT PRIMARY KEY,slug TEXT,title TEXT,status TEXT,published_at TEXT);
    CREATE TABLE comments(id TEXT PRIMARY KEY,content_id TEXT,user_id TEXT,parent_id TEXT,body TEXT,status TEXT,visibility TEXT DEFAULT 'visible',language TEXT,created_at TEXT,updated_at TEXT,edited_at TEXT,deleted_at TEXT,report_count INTEGER DEFAULT 0);
    CREATE TABLE comment_likes(comment_id TEXT,user_id TEXT,created_at TEXT,PRIMARY KEY(comment_id,user_id));
    CREATE TABLE comment_suspensions(user_id TEXT PRIMARY KEY,suspended_until TEXT,reason TEXT,created_at TEXT,updated_at TEXT);
    CREATE TABLE comment_reports(id TEXT PRIMARY KEY,comment_id TEXT,reporter_user_id TEXT,reason TEXT,details TEXT,status TEXT DEFAULT 'open',created_at TEXT,UNIQUE(comment_id,reporter_user_id));
    CREATE TABLE notifications(id TEXT,user_id TEXT,title TEXT,url TEXT,created_at TEXT);
    CREATE TABLE admin_notifications(id TEXT,type TEXT,title TEXT,body TEXT,target_url TEXT,target_type TEXT,target_id TEXT,created_at TEXT);
    CREATE TABLE comment_moderation_actions(id TEXT,comment_id TEXT,admin_user_id TEXT,action TEXT,reason TEXT,created_at TEXT);
    CREATE TABLE admin_audit_log(id TEXT,admin_user_id TEXT,action TEXT,target_type TEXT,target_id TEXT,metadata TEXT,created_at TEXT);
    CREATE TABLE security_rate_limits(bucket_hash TEXT PRIMARY KEY,action TEXT,attempts INTEGER DEFAULT 1,window_started_at TEXT,blocked_until TEXT,updated_at TEXT);
    INSERT INTO users VALUES ('user','User','user@example.test','USER',0,'2026-01-01',1),('contributor','Contributor','contributor@example.test','CONTRIBUTOR',0,'2026-01-01',1),('admin','Admin','admin@example.test','ADMIN',0,'2026-01-01',1);
    INSERT INTO user_roles VALUES ('contributor','CONTRIBUTOR');
    INSERT INTO content_items VALUES ('story','story','Story','published','2020-01-01');
  `);
  const DB={prepare(sql){let args=[];return {
    bind(...values){args=values;return this;},
    async first(){return sqlite.prepare(sql).get(...args)||null;},
    async all(){return {results:sqlite.prepare(sql).all(...args)};},
    async run(){return sqlite.prepare(sql).run(...args);}
  };}};
  return {sqlite,env:{DB,SESSION_SECRET:'isolated-test-session-secret'}};
}

test('comment lifecycle, pagination, ownership and admin moderation', async () => {
  const {sqlite,env}=fixture();
  try {
    const cookies={};
    for(const role of ['user','contributor','admin']){
      const row=sqlite.prepare('SELECT * FROM users WHERE id=?').get(role);
      cookies[role]=(await createSessionCookie(row,env.SESSION_SECRET)).split(';')[0];
    }
    function ctx(role,method='GET',body,query=''){
      const headers={origin:'https://tamusni.science'};
      if(role)headers.cookie=cookies[role];
      if(body)headers['content-type']='application/json';
      return {env,request:new Request('https://tamusni.science/api/comments'+query,{method,headers,...(body?{body:JSON.stringify(body)}:{})})};
    }
    assert.equal((await comments.onRequestPost(ctx(null,'POST',{contentId:'story',body:'Guest'}))).status,401);
    const ids=[];
    for(let i=0;i<6;i++){
      const r=await comments.onRequestPost(ctx('user','POST',{contentId:'story',body:'Comment '+i,language:'ar'}));
      assert.equal(r.status,201);ids.push((await r.json()).id);
    }
    const first=await (await comments.onRequestGet(ctx('user','GET',null,'?contentId=story'))).json();
    assert.equal(first.items.length,5);assert.equal(first.total,6);assert.equal(first.items[0].owned,1);
    const second=await (await comments.onRequestGet(ctx(null,'GET',null,'?contentId=story&page=2'))).json();
    assert.equal(second.items.length,1);assert.equal(second.items[0].owned,0);
    const reply=await comments.onRequestPost(ctx('contributor','POST',{contentId:'story',parentId:ids[0],body:'A reply'}));
    assert.equal(reply.status,201);
    const replies=await (await comments.onRequestGet(ctx(null,'GET',null,'?contentId=story&parentId='+ids[0]))).json();
    assert.equal(replies.total,1);
    assert.equal((await comments.onRequestPost(ctx('contributor','POST',{action:'like',commentId:ids[0]}))).status,200);
    assert.equal((await reports.onRequestPost(ctx('contributor','POST',{targetType:'comment',targetId:ids[0],reason:'Review requested'}))).status,201);
    assert.equal((await comments.onRequestPatch(ctx('contributor','PATCH',{id:ids[0],body:'Not mine'}))).status,404);
    assert.equal((await comments.onRequestPatch(ctx('user','PATCH',{id:ids[0],body:'Edited comment'}))).status,200);
    assert.equal((await moderation.onRequestGet(ctx('user'))).status,403);
    assert.equal((await moderation.onRequestGet(ctx('contributor'))).status,403);
    assert.equal((await moderation.onRequestPatch(ctx('contributor','PATCH',{id:ids[0],action:'hide'}))).status,403);
    assert.equal((await moderation.onRequestPatch(ctx('admin','PATCH',{id:ids[0],action:'hide'}))).status,200);
    assert.equal((await moderation.onRequestPatch(ctx('admin','PATCH',{id:ids[0],action:'restore'}))).status,200);
    assert.equal((await comments.onRequestDelete(ctx('contributor','DELETE',{id:ids[0]}))).status,404);
    assert.equal((await comments.onRequestDelete(ctx('user','DELETE',{id:ids[0]}))).status,200);
  } finally {sqlite.close();}
});
