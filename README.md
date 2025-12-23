Provide queries description in  below:

Query 1: JOIN

Purpose: Show booking details along with customer and vehicle information.

Steps:

1.Select booking data from the bookings table.

2.Join users to get the customer name.

3.Join vehicles to get the vehicle name.

4.Display booking dates and status.

5.Sort results by booking_id.

Result:
Each row represents one booking with its customer and vehicle details.

Query 2: EXISTS (NOT EXISTS)

Purpose: Find vehicles that have never been booked.

Steps:

1.Select all vehicles from the vehicles table.

2.Use NOT EXISTS to check for vehicles without matching records in bookings.

3.Return only vehicles that do not appear in the bookings table.

4.Sort by vehicle_id.

Result:
A list of vehicles that have no bookings at all.

Query 3: WHERE

Purpose: Filter vehicles based on conditions.

Steps:

1.Select vehicle details from the vehicles table.

2.Filter vehicles with status = 'available'.

3.Further filter to only vehicles of type 'car'.

Result:
Available cars only.

Query 4: GROUP BY and HAVING (Fixed)

Purpose: Find vehicles that have been booked more than 2 times.
Steps:

1.Join vehicles with bookings.

2.Group results by vehicle name.

3.Count bookings per vehicle.

4.Use HAVING to keep only vehicles with more than 2 bookings.

Result:
Vehicles that are frequently booked.
