-- 01-01 各プレイヤーの最初の3つの行動（模範解答）
SELECT
    p.player_name,
    w.action_no,
    l.location_name,
    w.action_type
FROM (
    SELECT
        player_id,
        location_id,
        action_type,
        -- プレイヤーごとに、時刻の早い順に 1, 2, 3, ... と番号を付ける。
        -- 同じ時刻の行動があっても番号が毎回同じになるよう、log_id で順番を決めきる。
        row_number() OVER (
            PARTITION BY player_id
            ORDER BY acted_at, log_id
        ) AS action_no
    FROM action_logs
) AS w
JOIN players   AS p ON p.player_id   = w.player_id
JOIN locations AS l ON l.location_id = w.location_id
-- ウィンドウ関数の結果は、同じ SELECT の WHERE では使えないので、外側で絞る
WHERE w.action_no <= 3
-- OVER の中の ORDER BY は番号の付け方を決めるだけ。結果の並びはここで決める
ORDER BY p.player_name, w.action_no;
