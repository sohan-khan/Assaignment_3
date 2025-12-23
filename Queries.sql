 --Query 1:JOIN
SELECT
  b.booking_id,
  u.name AS customer_name,
  v.name AS vehicle_name,
  b.start_date,
  b.end_date,
  b.status
FROM
  bookings b
  JOIN users u ON b.user_id = u.user_id
  JOIN vehicles v ON b.vehicle_id = v.vehicle_id
ORDER BY
  b.booking_id;

--query 2:EXISTS
SELECT
    v.*
FROM vehicles v
WHERE NOT EXISTS (
    SELECT b.vehicle_id
    FROM bookings b
    WHERE b.vehicle_id = v.vehicle_id
)
ORDER BY v.vehicle_id;

--query 3:WHERE
SELECT
  vehicle_id,
  name,
  type,
  model,
  registration_number,
  rental_price,
  status
FROM
  vehicles
WHERE
  status = 'available'
  AND
type = 'car';

--query 4:GROUP BY and HAVING
select
  v.name as vehicle_name,
  count(b.booking_id) as total_bookings
from
  vehicles v
  right join bookings b on v.vehicle_id = b.vehicle_id
group by
  v.name
having
  count(b.booking_id) > 2
  