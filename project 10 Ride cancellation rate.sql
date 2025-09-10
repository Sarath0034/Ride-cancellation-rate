
CREATE TABLE users (
  users_id INT PRIMARY KEY,
  banned   VARCHAR(3),  
  ROLE     VARCHAR(10)  
);


CREATE TABLE trips (
  id         INT PRIMARY KEY,
  client_id  INT,
  driver_id  INT,
  city_id    INT,
  status     VARCHAR(30),
  request_at DATE
);


INSERT INTO users VALUES
(1, 'No',  'client'),
(2, 'Yes', 'client'),
(3, 'No',  'client'),
(4, 'No',  'client'),
(10,'No',  'driver'),
(11,'No',  'driver'),
(12,'No',  'driver'),
(13,'No',  'driver');


INSERT INTO trips VALUES
(1, 1, 10, 1,  'completed',            '2023-07-12'),
(2, 2, 11, 1,  'cancelled_by_driver',  '2023-07-12'),
(3, 3, 12, 6,  'completed',            '2023-07-12'),
(4, 4, 13, 6,  'cancelled_by_client',  '2023-07-12'),
(5, 1, 10, 1,  'completed',            '2023-07-13'),
(6, 2, 11, 6,  'completed',            '2023-07-13'),
(7, 3, 12, 6,  'completed',            '2023-07-13'),
(8, 2, 12, 12, 'completed',            '2023-07-14'),
(9, 3, 10, 12, 'completed',            '2023-07-14'),
(10,4, 13, 12, 'cancelled_by_driver',  '2023-07-14');

SELECT * FROM public.trips

SELECT
  request_at AS DAY,
  ROUND(
    COUNT(*) FILTER (WHERE status IN ('cancelled_by_driver','cancelled_by_client'))::NUMERIC
    / COUNT(*),
    2
  ) AS cancellation_rate
FROM trips t
JOIN users c ON t.client_id = c.users_id AND c.banned = 'No'
JOIN users d ON t.driver_id = d.users_id AND d.banned = 'No'
GROUP BY request_at
ORDER BY DAY;



