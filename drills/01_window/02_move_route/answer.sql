SELECT
    P.player_name
    , W.log_id
    , FL.location_name AS from_location_name
    , TL.location_name AS to_location_name
  FROM
  (SELECT
      player_id
      , log_id
      , LAG(location_id) OVER (PARTITION BY player_id ORDER BY acted_at ASC, log_id ASC) AS from_location_id
      , location_id AS to_location_id
      , action_type
      , acted_at
    FROM action_logs
  ) AS W
  JOIN players AS P
    ON P.player_id = W.player_id
  LEFT JOIN locations AS FL
    ON FL.location_id = W.from_location_id
  JOIN locations AS TL
    ON TL.location_id = W.to_location_id
 WHERE W.action_type = 'move'
  ORDER BY
    P.player_name ASC
    , W.acted_at ASC
    , W.log_id ASC