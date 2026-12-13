-- 01-03 話した回数の累計と、直近3つの中の回数（模範解答）
SELECT
    a.log_id,
    a.action_type,
    -- 累計: 最初の行から今の行まで
    sum(CASE WHEN a.action_type = 'talk' THEN 1 ELSE 0 END)
        OVER (by_time ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS talk_total,
    -- 直近3つ: 2つ前の行から今の行まで
    sum(CASE WHEN a.action_type = 'talk' THEN 1 ELSE 0 END)
        OVER (by_time ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS talk_recent3
FROM action_logs AS a
JOIN players AS p ON p.player_id = a.player_id
-- プレイヤーで絞ると、区切り（PARTITION BY player_id）ごと丸ごと残るか消えるかなので、
-- ウィンドウ関数より先に絞っても、残ったプレイヤーの結果は変わらない（01-02 との違い）
WHERE p.player_name = 'sora'
-- 2つの列で同じ区切りと並べ方を使うので、WINDOW 句で名前を付けて1か所にまとめる。
-- フレームは列ごとに違うので、OVER の中で書き足す
WINDOW by_time AS (PARTITION BY a.player_id ORDER BY a.acted_at, a.log_id)
ORDER BY a.acted_at, a.log_id;
