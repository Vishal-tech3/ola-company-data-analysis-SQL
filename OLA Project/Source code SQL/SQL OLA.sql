CREATE DATABASE ola;
USE ola;

#data cleaning and manipulation

desc ola;

select * from ola;

-- data cleaning
SET SQL_SAFE_UPDATES = 0;

alter table ola 
drop column `MyUnknownColumn`;

ALTER TABLE ola
DROP COLUMN `MyUnknownColumn_[0]`;

alter table ola 
rename column `ï»¿Date` to Date;

#fix date type
alter table ola
modify column Date date;

alter table ola
modify  Booking_ID varchar(15);

alter table ola
modify  customer_id varchar(15);
    
alter table ola modify Time time;

update ola
set time = replace(time, '.',':');

set sql_safe_updates =1;



#Analysis & result
#. Dataset size

select count(*) Total_rows from ola;
 
#1. Retrieve all successful bookings:
SELECT 
count(*) Successful_bookings
FROM ola
WHERE booking_status = 'success';
 
#2. Find the average ride distance for each vehicle type:
SELECT 
vehicle_type,
AVG(ride_distance) AS avg_ride_distance
FROM ola
GROUP BY vehicle_type;

 
#3. Get the total number of canceled rides by customers:

SELECT 
COUNT(booking_status) AS num_of_rides_cancelled_by_customers
FROM ola
WHERE booking_status = 'Canceled by Customer';

 
#4. List the top 5 customers who booked the highest number of rides:

SELECT 
customer_id,
COUNT(customer_id) AS rides_booked
FROM ola
WHERE booking_status = 'success'
GROUP BY customer_id
ORDER BY rides_booked DESC
LIMIT 5;

 

#5. Get rides cancelled by drivers (personal & car issues):

SELECT 
COUNT(booking_status) AS num_of_rides_cancelled_by_driver
FROM ola
WHERE booking_status = 'canceled by driver'
AND canceled_rides_by_driver = 'Personal & Car related issue'
GROUP BY booking_status;

 

#6. Max and Min driver ratings for Prime Sedan:

SELECT 
    MIN(driver_ratings) AS minimum_ratings_of_driver,
    MAX(driver_ratings) AS maximum_ratings_of_driver
FROM ola
WHERE vehicle_type = 'prime sedan';

 

#7. Rides paid using UPI:

SELECT 
COUNT(*) AS total_payments_made_by_upi
FROM ola
WHERE payment_method = 'upi'
GROUP BY payment_method;
 

#8. Average customer rating per vehicle:

SELECT 
vehicle_type,
ROUND(AVG(customer_rating),3) AS customer_ratings
FROM ola
GROUP BY vehicle_type;

 
#9. Total revenue from successful rides:
SELECT 
SUM(booking_value) AS total_revenue
FROM ola
WHERE booking_status = 'success';

 

#10. Incomplete rides with reason:
SELECT 
booking_id,
booking_status,
customer_id,
vehicle_type,
incomplete_rides_reason,
booking_value
FROM ola
WHERE booking_status != 'success';
