SELECT
    W.player_name
    , W.log_id
    , W.location_name
    , (EXTRACT(EPOCH FROM W.gap) / 60)::integer AS gap_minutes
  FROM
  (
    SELECT
        P.player_name
        , AL.log_id
        , L.location_name
        , AL.acted_at
        , (LEAD(AL.acted_at) OVER (by_time)) - AL.acted_at AS gap
      FROM action_logs AS AL
      JOIN players AS P
        ON P.player_id = AL.player_id
      JOIN locations AS L
        ON L.location_id = AL.location_id
      WINDOW by_time AS (PARTITION BY AL.player_id ORDER BY AL.acted_at ASC, AL.log_id ASC)
  ) AS W
 WHERE W.gap IS NOT NULL
   AND W.gap >= interval '60 minutes'
  ORDER BY
    W.player_name ASC
    , W.acted_at ASC
    , W.log_id ASC