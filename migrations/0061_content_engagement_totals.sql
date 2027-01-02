-- Materialize lifetime-unique views and likes for public lists.
CREATE TABLE content_engagement_totals (
 content_id TEXT PRIMARY KEY REFERENCES content_items(id) ON DELETE CASCADE,
 views INTEGER NOT NULL DEFAULT 0 CHECK(views>=0), likes INTEGER NOT NULL DEFAULT 0 CHECK(likes>=0)
);
INSERT INTO content_engagement_totals(content_id,views,likes)
 SELECT c.id,(SELECT COUNT(*) FROM content_unique_views v WHERE v.content_id=c.id),
 (SELECT COUNT(*) FROM content_likes l WHERE l.content_id=c.id) FROM content_items c;
CREATE TRIGGER engagement_new_content AFTER INSERT ON content_items BEGIN
 INSERT INTO content_engagement_totals(content_id) VALUES(NEW.id);
END;
CREATE TRIGGER engagement_view_add AFTER INSERT ON content_unique_views BEGIN
 UPDATE content_engagement_totals SET views=views+1 WHERE content_id=NEW.content_id;
END;
CREATE TRIGGER engagement_view_remove AFTER DELETE ON content_unique_views BEGIN
 UPDATE content_engagement_totals SET views=MAX(0,views-1) WHERE content_id=OLD.content_id;
END;
CREATE TRIGGER engagement_like_add AFTER INSERT ON content_likes BEGIN
 UPDATE content_engagement_totals SET likes=likes+1 WHERE content_id=NEW.content_id;
END;
CREATE TRIGGER engagement_like_remove AFTER DELETE ON content_likes BEGIN
 UPDATE content_engagement_totals SET likes=MAX(0,likes-1) WHERE content_id=OLD.content_id;
END;
