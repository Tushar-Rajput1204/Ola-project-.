create database ola ;
use ola;
show tables;

select * from ola;

-- 1. Retrieve all successful bookings:
SELECT * FROM ola WHERE Booking_Status = 'Success';
-- 2. Find the average ride distance for each vehicle type:
SELECT Vehicle_Type, AVG(Ride_Distance) as avg_distance FROM ola GROUP BY
Vehicle_Type;
-- 3. Get the total number of cancelled rides by customers:
SELECT 
    COUNT(*) AS cancelled_customer
FROM
    ola
WHERE
    booking_status = 'canceled by customer';
-- 4. List the top 5 customers who booked the highest number of rides:
select Customer_ID,count(Booking_id) as total_rides from ola group by Customer_ID order by total_rides desc limit 5;
-- --5 get the number of rides cancelled by drivers due to persnol and car-realted issues
select count(*) from ola where Canceled_Rides_by_Driver = 'Personal & Car related issue';
--  5 find the max and min drivers ratings for prime sedan bookings;
select max(Driver_Ratings) as max_rating,
min(Driver_Ratings) as min_rating from ola where Vehicle_type = 'prime sedan';
-- 7 retrive all redes where payments was made using upi
select * from ola where Payment_Method = 'upi';
-- 8 find the avg customore rating vehucle type
select Vehicle_Type ,avg(Customer_Rating) as avg_customrerating
from ola group by Vehicle_Type;

-- 9 calculate the total booking valus of rides complted successfulkly;
select sum(Booking_Value) as tota_succefully_valuse
from ola where Booking_Status = 'success';

-- 10 list all oincomplte rides aalong wth the reson ;
select Booking_ID , Incomplete_Rides_Reason  from ola where Incomplete_Rides = 'yes';

select*from ola;
select * from ola;