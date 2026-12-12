-- 練習用のデータ。期待する結果を手で計算できるよう、少なめにしてある。
-- ID は読みやすさのために明示して入れ、最後に自動採番の続きを合わせる。

INSERT INTO players (player_id, player_name, started_at) VALUES
    (1, 'aki',  '2026-12-01 09:55'),
    (2, 'ren',  '2026-12-01 19:50'),
    (3, 'sora', '2026-12-02 08:50');

-- 場所の木構造
--   村(1) ─┬ 広場(2)
--          ├ 宿屋(3)
--          └ 鍛冶屋(4)
--   森(5) ─┬ 森の入口(6)
--          ├ 泉(7)
--          └ 洞窟(8) ─ 洞窟の奥(9)
INSERT INTO locations (location_id, location_name, parent_location_id) VALUES
    (1, '村',       NULL),
    (2, '広場',     1),
    (3, '宿屋',     1),
    (4, '鍛冶屋',   1),
    (5, '森',       NULL),
    (6, '森の入口', 5),
    (7, '泉',       5),
    (8, '洞窟',     5),
    (9, '洞窟の奥', 8);

-- 道（向きあり。行き来できる道は両方向を入れる）
--   広場 ⇔ 宿屋、広場 ⇔ 鍛冶屋、広場 ⇔ 森の入口、
--   森の入口 ⇔ 泉、森の入口 ⇔ 洞窟、洞窟 → 洞窟の奥（一方通行）
INSERT INTO location_links (from_location_id, to_location_id) VALUES
    (2, 3), (3, 2),
    (2, 4), (4, 2),
    (2, 6), (6, 2),
    (6, 7), (7, 6),
    (6, 8), (8, 6),
    (8, 9);

INSERT INTO characters (character_id, character_name, job, home_location_id) VALUES
    (1, 'ミナ',   '宿屋の主人', 3),
    (2, 'ゴルド', '鍛冶屋',     4),
    (3, 'リコ',   '旅の商人',   2),
    (4, 'ハル',   '森の番人',   6),
    (5, 'セラ',   '泉の精',     7);

INSERT INTO flags (flag_id, flag_key, description) VALUES
    (1, 'met_mina',        'ミナと知り合った'),
    (2, 'got_map',         'リコから地図をもらった'),
    (3, 'sword_repaired',  'ゴルドに剣を直してもらった'),
    (4, 'forest_opened',   'ハルに森へ入る許しをもらった'),
    (5, 'spirit_blessing', 'セラの祝福を受けた'),
    (6, 'cave_cleared',    '洞窟の奥までたどり着いた');

INSERT INTO dialogues (dialogue_id, character_id, line_no, body, required_flag_id) VALUES
    (1, 1, 1, 'いらっしゃい。旅の人？',                   NULL),
    (2, 1, 2, '森へ行くなら、番人に話を通しておきな。',   1),
    (3, 2, 1, '剣を直してほしいなら、材料を持ってきな。', NULL),
    (4, 2, 2, 'いい剣になったぞ。',                       3),
    (5, 3, 1, 'この辺りの地図、いるかい？',               NULL),
    (6, 3, 2, '地図は役に立ったかい？',                   2),
    (7, 4, 1, 'ここから先は森だ。気をつけて行け。',       NULL),
    (8, 4, 2, '洞窟の奥には近づくな。',                   4),
    (9, 5, 1, '……あなたに祝福を。',                       4);

INSERT INTO player_flags (player_id, flag_id, set_at) VALUES
    (1, 2, '2026-12-01 10:05'),
    (1, 1, '2026-12-01 10:15'),
    (1, 4, '2026-12-01 11:05'),
    (2, 1, '2026-12-01 20:03'),
    (2, 4, '2026-12-02 21:02'),
    (3, 2, '2026-12-02 09:02'),
    (3, 3, '2026-12-02 09:13'),
    (3, 1, '2026-12-02 09:41'),
    (3, 4, '2026-12-03 08:12'),
    (3, 5, '2026-12-03 08:35');

INSERT INTO action_logs (log_id, player_id, location_id, action_type, target_character_id, acted_at) VALUES
    -- aki（1日目）
    ( 1, 1, 2, 'move',     NULL, '2026-12-01 10:00'),
    ( 2, 1, 2, 'talk',     3,    '2026-12-01 10:05'),
    ( 3, 1, 3, 'move',     NULL, '2026-12-01 10:12'),
    ( 4, 1, 3, 'talk',     1,    '2026-12-01 10:15'),
    ( 5, 1, 4, 'move',     NULL, '2026-12-01 10:30'),
    ( 6, 1, 4, 'talk',     2,    '2026-12-01 10:32'),
    ( 7, 1, 2, 'move',     NULL, '2026-12-01 10:50'),
    ( 8, 1, 6, 'move',     NULL, '2026-12-01 11:00'),
    ( 9, 1, 6, 'talk',     4,    '2026-12-01 11:05'),
    (10, 1, 7, 'move',     NULL, '2026-12-01 11:20'),
    (11, 1, 7, 'examine',  NULL, '2026-12-01 11:22'),
    -- ren（1日目の夜と2日目の夜）
    (12, 2, 2, 'move',     NULL, '2026-12-01 20:00'),
    (13, 2, 3, 'move',     NULL, '2026-12-01 20:01'),
    (14, 2, 3, 'talk',     1,    '2026-12-01 20:03'),
    (15, 2, 2, 'move',     NULL, '2026-12-01 20:10'),
    (16, 2, 6, 'move',     NULL, '2026-12-01 20:30'),
    (17, 2, 6, 'examine',  NULL, '2026-12-01 20:31'),
    (18, 2, 6, 'move',     NULL, '2026-12-02 21:00'),
    (19, 2, 6, 'talk',     4,    '2026-12-02 21:02'),
    (20, 2, 8, 'move',     NULL, '2026-12-02 21:15'),
    (21, 2, 8, 'examine',  NULL, '2026-12-02 21:40'),
    -- sora（2日目の朝と3日目の朝）
    (22, 3, 2, 'move',     NULL, '2026-12-02 09:00'),
    (23, 3, 2, 'talk',     3,    '2026-12-02 09:02'),
    (24, 3, 4, 'move',     NULL, '2026-12-02 09:10'),
    (25, 3, 4, 'talk',     2,    '2026-12-02 09:12'),
    (26, 3, 4, 'use_item', NULL, '2026-12-02 09:13'),
    (27, 3, 3, 'move',     NULL, '2026-12-02 09:40'),
    (28, 3, 3, 'talk',     1,    '2026-12-02 09:41'),
    (29, 3, 3, 'talk',     1,    '2026-12-02 09:45'),
    (30, 3, 2, 'move',     NULL, '2026-12-03 08:00'),
    (31, 3, 6, 'move',     NULL, '2026-12-03 08:10'),
    (32, 3, 6, 'talk',     4,    '2026-12-03 08:12'),
    (33, 3, 7, 'move',     NULL, '2026-12-03 08:30'),
    (34, 3, 7, 'talk',     5,    '2026-12-03 08:35'),
    (35, 3, 7, 'use_item', NULL, '2026-12-03 08:36');

-- 自動採番の続きを、入れた ID の最大値の次に合わせる
SELECT setval(pg_get_serial_sequence('players',     'player_id'),    max(player_id))    FROM players;
SELECT setval(pg_get_serial_sequence('locations',   'location_id'),  max(location_id))  FROM locations;
SELECT setval(pg_get_serial_sequence('characters',  'character_id'), max(character_id)) FROM characters;
SELECT setval(pg_get_serial_sequence('flags',       'flag_id'),      max(flag_id))      FROM flags;
SELECT setval(pg_get_serial_sequence('dialogues',   'dialogue_id'),  max(dialogue_id))  FROM dialogues;
SELECT setval(pg_get_serial_sequence('action_logs', 'log_id'),       max(log_id))       FROM action_logs;
