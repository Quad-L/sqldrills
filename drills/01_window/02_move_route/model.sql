-- 01-02 どこからどこへ移動したか（模範解答）
SELECT
    p.player_name,
    w.log_id,
    lf.location_name AS from_location_name,
    lt.location_name AS to_location_name
FROM (
    SELECT
        log_id,
        player_id,
        action_type,
        acted_at,
        location_id AS to_location_id,
        -- 同じプレイヤーの、ひとつ前の行動の場所。最初の行動では NULL になる。
        -- 「ひとつ前の行動」は移動以外も含むので、ここではまだ move に絞らない
        -- （WHERE はウィンドウ関数より先に処理されるため、同じ SELECT で絞ると
        --   「ひとつ前の移動」になってしまう）
        lag(location_id) OVER (
            PARTITION BY player_id
            ORDER BY acted_at, log_id
        ) AS from_location_id
    FROM action_logs
) AS w
JOIN players AS p ON p.player_id = w.player_id
-- 「どこから」は最初の行動で NULL になるので LEFT JOIN（行を消さない）
LEFT JOIN locations AS lf ON lf.location_id = w.from_location_id
-- 「どこへ」は必ずあるので JOIN
JOIN locations AS lt ON lt.location_id = w.to_location_id
-- LAG を付け終わってから、移動だけに絞る
WHERE w.action_type = 'move'
ORDER BY p.player_name, w.acted_at, w.log_id;
