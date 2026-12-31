import { chromium } from '@playwright/test';
import assert from 'node:assert/strict';

const browser=await chromium.launch({channel:'chrome',headless:true});
const slug='nist-cadre-evaluation-deepfakes-preuves';
try {
  for(const [locale,width] of [['fr',1440],['fr',320],['ar',320],['ar',390],['en',390],['es',390],['pt',390]]){
    const context=await browser.newContext({viewport:{width,height:800}});
    const page=await context.newPage();
    try{
      const response=await page.goto('https://tamusni.science/'+locale+'/articles/'+slug+'/',{waitUntil:'domcontentloaded'});
      assert.equal(response.status(),200);
      assert.equal(await page.locator('html').getAttribute('dir'),locale==='ar'?'rtl':'ltr');
      const input=page.locator('#comment-body');
      await input.fill('Brouillon de test local');
      await page.locator('[data-comments-form] button[type=submit]').click();
      const dialog=page.locator('dialog.comment-login-dialog');
      await dialog.waitFor();
      const login=dialog.locator('a').first();
      assert.match(await login.getAttribute('href'),/\?next=/);
      await dialog.locator('button').click();
      assert.equal(await input.inputValue(),'Brouillon de test local');
      await page.locator('[data-comments-form] button[type=submit]').click();
      await Promise.all([page.waitForURL('**/connexion/**'),dialog.locator('a').first().click()]);
      await page.goBack({waitUntil:'domcontentloaded'});
      await input.waitFor();
      assert.equal(await input.inputValue(),'Brouillon de test local');
      const overflow=await page.evaluate(()=>document.documentElement.scrollWidth>innerWidth+1);
      assert.equal(overflow,false);
      console.log('PASS',locale,width);
    }finally{await context.close();}
  }
}finally{await browser.close();}
