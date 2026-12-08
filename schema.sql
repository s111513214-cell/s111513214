-- SQLite schema for Delta Force fan guide
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS guide_sections (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS guide_articles (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    section_id TEXT NOT NULL,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    game_version TEXT DEFAULT '待更新',
    updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (section_id) REFERENCES guide_sections(id)
);

CREATE TABLE IF NOT EXISTS checklist_items (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    item TEXT NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0
);

INSERT OR IGNORE INTO guide_sections (id, title, sort_order) VALUES
('start', '新手入門', 1),
('modes', '模式指南', 2),
('team', '小隊合作', 3);

INSERT INTO guide_articles (section_id, title, content)
SELECT 'start', '先確認任務', '進場前閱讀任務目標、地圖提示與裝備限制，先決定本局目標。'
WHERE NOT EXISTS (SELECT 1 FROM guide_articles WHERE title = '先確認任務');

INSERT INTO guide_articles (section_id, title, content)
SELECT 'modes', '烽火地帶', '以搜集、任務與成功撤離為核心；規劃進出路線並管理風險。'
WHERE NOT EXISTS (SELECT 1 FROM guide_articles WHERE title = '烽火地帶');

INSERT INTO guide_articles (section_id, title, content)
SELECT 'modes', '全面戰場', '以團隊目標與區域控制為主；配合隊伍推進、支援與防守。'
WHERE NOT EXISTS (SELECT 1 FROM guide_articles WHERE title = '全面戰場');

INSERT INTO guide_articles (section_id, title, content)
SELECT 'team', '報點四要素', '位置、方向、觀察到的狀況、需要的支援。'
WHERE NOT EXISTS (SELECT 1 FROM guide_articles WHERE title = '報點四要素');

INSERT INTO checklist_items (item, sort_order)
SELECT '確認本局模式與任務目標', 1
WHERE NOT EXISTS (SELECT 1 FROM checklist_items WHERE item = '確認本局模式與任務目標');
INSERT INTO checklist_items (item, sort_order)
SELECT '確認裝備、補給與背包空間', 2
WHERE NOT EXISTS (SELECT 1 FROM checklist_items WHERE item = '確認裝備、補給與背包空間');
INSERT INTO checklist_items (item, sort_order)
SELECT '與隊友確認分工及撤離共識', 3
WHERE NOT EXISTS (SELECT 1 FROM checklist_items WHERE item = '與隊友確認分工及撤離共識');
