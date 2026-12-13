-- 01-04 しばらく遊ばなかったところ（模範解答）
SELECT
    w.player_name,
    w.log_id,
    w.location_name,
    -- 時間の長さを秒の数にし、60 で割って「まるまる何分たったか」にする（切り捨て）
    floor(extract(epoch FROM w.gap) / 60)::integer AS gap_minutes
FROM (
    SELECT
        p.player_name,
        a.log_id,
        a.acted_at,
        l.location_name,
        -- 同じプレイヤーの次の行動までの時間の長さ（interval）。
        -- 最後の行動では LEAD が NULL を返すので、gap も NULL になる
        lead(a.acted_at) OVER (
            PARTITION BY a.player_id
            ORDER BY a.acted_at, a.log_id
        ) - a.acted_at AS gap
    FROM action_logs AS a
    JOIN players   AS p ON p.player_id   = a.player_id
    JOIN locations AS l ON l.location_id = a.location_id
) AS w
-- interval のまま比べる。gap が NULL（最後の行動）だと比べた結果も NULL になり、
-- WHERE は true の行しか残さないので、最後の行動は自然に除かれる
WHERE w.gap >= interval '60 minutes'
ORDER BY w.player_name, w.acted_at, w.log_id;
