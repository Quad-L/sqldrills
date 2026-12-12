SELECT
    P.player_name
    , W.rn AS action_no
    , L.location_name
    , W.action_type
  FROM
  (SELECT
        player_id
        , row_number() OVER (PARTITION BY player_id ORDER BY acted_at ASC) AS rn
        , location_id
        , action_type
      FROM action_logs
  ) W
  LEFT JOIN locations AS L
    ON L.location_id = W.location_id
  LEFT JOIN players AS P
    ON P.player_id   = W.player_id
 WHERE W.rn <= 3
  ORDER BY
    P.player_name
    , W.rn  