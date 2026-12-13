SELECT
    W.log_id
    , W.action_type
    , W.talk_total
    , W.talk_recent3
  FROM (
    SELECT
        log_id
        , action_type
        , player_id
        , SUM(
            CASE WHEN action_type = 'talk' THEN 1 ELSE 0 END
          ) 
          OVER (PARTITION BY player_id ORDER BY acted_at ASC, log_id ASC
                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS talk_total
        , SUM(
            CASE WHEN action_type = 'talk' THEN 1 ELSE 0 END
          ) 
          OVER (PARTITION BY player_id ORDER BY acted_at ASC, log_id ASC
                ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS talk_recent3
        , acted_at
      FROM action_logs
    ) AS W
  JOIN players AS P
    ON P.player_id = W.player_id
 WHERE P.player_name = 'sora'
  ORDER BY
    W.acted_at ASC
    , W.log_id ASC