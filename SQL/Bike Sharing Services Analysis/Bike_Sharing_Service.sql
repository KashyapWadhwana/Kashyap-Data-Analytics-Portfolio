select * from bikes_data; 		#bike_id, bike_type, purchase_date, last_maintenance_date  
select * from maintenance_data; #bike_id, maintenance_date, issue_reported, downtime_hours 
select * from revenue_data; 	#user_id, date, payment_tyoe, total_fare, fines
select * from stations_data; 	#station_id, station_name, latitude, longitude, city, bike_capacity, total_bikes_available 
select * from trips_data; 		# trip_id, user_id, bike_id, start_station_id, end_station_id, start_time, end_time, trip_duration_min, distance_km, ride_type
select * from users_data;		#user_id, age, gender, subscription_type, signup_date, city
select * from weather_data; 	#city, date, temperature_C, rainfall_MM, wind_speed_kmh, humidity_pct

----------------------------------------------------------------------------------------------------------------------

/*
Q1. How does the volume of records in each dataset compare to expected operational usage?
*/

-- New table name  as BikeData, counted all the records, apply condition for each and every table
-- Imp:- 20,000 threshold is an example, not a confirmed expected volume

select 'BikeData' as Table_name, count(*) as Total_records, Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from bikes_data
UNION ALL 
select 'MaintenanceData' , count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified From maintenance_data
UNION ALL
select 'RevenueData', count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from revenue_data
UNION ALL 
select 'StationData', count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from stations_data
UNION ALL 
select 'TripsData', count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from trips_data
UNION ALL
select 'UserData', count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from users_data
UNION ALL 
select 'WeatherData', count(*), Case when count(*)<20000 THEN 'No' Else 'Yes' End as Expected_Volume_Verified from weather_data;

----------------------------------------------------------------------------------------------------------------------------------------------------
/*
Q2. How do missing values in key fields impact the reliability of trip analysis?
*/
select * from trips_data;

select count(*) as missing_value
from trips_data
where Ride_Type = ''
OR 	Distance_KM = ''
OR Trip_Duration_Min = ''
OR End_Time = ''
OR Start_Time = ''
OR End_Station_ID = ''
OR Start_Station_ID = ''
OR Bike_ID = ''
OR User_ID= ''
OR Trip_ID = '';

#There are no missing values in Trips_data
#But to commulate everything in one 

select 'Ride_Type' as column_name, 
	sum(Case when 'Ride_Type' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Ride_Type' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Ride_Type' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Ride_Type' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Distance_KM' as column_name, 
	sum(Case when 'Distance_KM' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Distance_KM' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Distance_KM' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Distance_KM' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Trip_Duration_Min' as column_name, 
	sum(Case when 'Trip_Duration_Min' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Trip_Duration_Min' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Trip_Duration_Min' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Trip_Duration_Min' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 


select 'End_Time' as column_name, 
	sum(Case when 'End_Time' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'End_Time' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('End_Time' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('End_Time' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Start_Time' as column_name, 
	sum(Case when 'Start_Time' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Start_Time' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Start_Time' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Start_Time' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'End_Station_ID' as column_name, 
	sum(Case when 'End_Station_ID' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'End_Station_ID' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('End_Station_ID' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('End_Station_ID' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Start_Station_ID' as column_name, 
	sum(Case when 'Start_Station_ID' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Start_Station_ID' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Start_Station_ID' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Start_Station_ID' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Bike_ID' as column_name, 
	sum(Case when 'Bike_ID' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Bike_ID' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Bike_ID' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Bike_ID' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data

UNION ALL 

select 'Trip_ID' as column_name, 
	sum(Case when 'Trip_ID' IS NULL THEN 1 else 0 end) as missing_values, 
    round(sum(Case when 'Trip_ID' IS NULL THEN 1 else 0 end	) *100 /count(*),3) as percentile_missing, 
    case 
		when sum('Trip_ID' is null) *100 / count(*) <= 5 THEN 'Low'
        when sum('Trip_ID' is null) *100 / count(*)<=20 THEN 'Medium'
        else 'High'
	end as Impact_level
from trips_data;

----------------------------------------------------------------------------------------------------------------------------------------------------
select user_id, count(*) as duplicate_count 
from trips_data
group by 1
having count(*)>1
order by duplicate_count desc;
---------------------------------------------------------------------------------------------------------------------------------------------------

-- Q3. How are missing User IDs distributed across ride types, and what are the implications?

select ride_type, 
	COUNT(CASE WHEN User_ID is Null THEN 1 END) as Missing_User_ID_Count, 
    Count(*) as Total_Trips, 
   Round(COUNT(CASE WHEN User_ID is Null THEN 1 END)*100 / Count(*),2) as Percentage
From trips_data
Group by 1
Order by 1;

--------------------------------------------------------------------------------------------------------------------------------------------------
-- Q4. How should duplicate trip records be handled while ensuring a valid ride history?

select * from trips_data;

select Trip_ID, Start_Time, User_ID, Bike_ID, count(*) as duplicate_records
from trips_data
group by 1,2,3,4
having count(*)>1;

Select *, 
	row_number() over (partition by Trip_id, start_time, user_id,bike_id order by Trip_id) as rn
from trips_data;

with cte1 as(
Select *, 
	row_number() over (partition by Trip_id, start_time, user_id,bike_id order by Trip_id) as rn
from trips_data
)
select * 
from cte1 
where rn=1;

-- Ans- No rows are returned means currently there are no duplicate records in the dataset

--------------------------------------------------------------------------------------------------------------------------------------------------
-- Q5. What is the best approach to handle missing User IDs in the dataset?

-- First we need to find the number of missing values in dataset 

select user_id, 
	sum(case when user_id is null then 1 else 0 end) as missing_user_count
from trips_data
group by 1;

-- check missing user id by start station

select * from trips_data;

select start_station_id, count(*) as missing_user_id
from trips_data
where User_ID is null 
group by 1
order by missing_user_id desc;

-- once the missing ids are found we can fill them with 'Casual Unknown' using update
/*
update trips_data
set user_id = 'Casual Unknown'
where user_id is null

This is will replace all null values in user_id with Casual Unknown
*/

---------------------------------------------------------------------------------------------------
-- Q6. What adjustments should be made to correct negative trip durations?

select * from trips_data;

select *
from trips_data
order by Trip_Duration_Min desc;

select *, 
	timestampdiff(Minute, Start_time, End_time) as Trip_duration_min
from trips_data
where end_time<start_time;

-- There are no negative trip duration in this dataset

/*
But if we had to categorize the negative trip duration then -5 would be the threshold and we would remove any record lower than -5(-6,-12).
This query might seperate minor and major errors

select Case WHEN timestempdiff(Minute, Start_time, end_time) >= -5 THEN 'Minor_Error' ELSE 'Major Error' END as error_category,
       count(*) as total_records
from trips_data
where end_time < Start_time 
group by 1;
            
*/

------------------------------------------------------------------------------------------------------------------------------------------------

-- Q7. How should station names be standardized to avoid inconsistencies in trip aggregation?

select * from stations_data;

-- no such data found in dataset

----------------------------------------------------------------------------------------------------------------------------------------------------------

-- Q8. How does bike usage fluctuate throughout the day, and how does peak-hour demand vary across users?

select * from trips_data;

select date_format(Start_time, '%H') as Hour_of_Day, count(*) as Total_Trips, Case when count(*) >= 2050 THEN 'Peak' Else 'Off-Peak' END as Peak_Off_Peak
from trips_data
group by 1
order by hour_of_day asc;

select date_format(Start_time, '%H') as Hour_of_Day, count(*) as Total_Trips, Case when count(*) >= 2090 THEN 'Peak' Else 'Off-Peak' END as Peak_Off_Peak
from trips_data
group by 1
order by Peak_Off_Peak desc;

-- Here off- peak hour are 00, 14,18. We can see a pattern where these timings are off-peak as people might sleep or some take bikes just before these timings

---------------------------------------------------------------------------------------------------------------------------------------------------------

-- Q9. How do weekday and weekend ride patterns differ across different locations?

select date_format(start_time, '%w') as Day_type, count(*) as Total_Rides, avg(timestampdiff(minute, start_time, end_time)) as Avg_Trip_Duration
from trips_data
group by 1
order by day_type;

-- But as per the required format we need the day_type in weekday and weekend format

select Case when dayofweek(start_time) IN (1,7) THEN 'Weekend' Else 'Weekday' End as Day_type, count(*) as Total_Rides, 
avg(timestampdiff(minute, start_time, end_time)) as Avg_Trip_Duration
from trips_data
group by 1;

-- Compare Weekday and Weekend Demand Across Stations

select * from stations_data;
select * from trips_data;

select s.station_name, 
sum(Case when dayofweek(t.start_time) NOT IN (1,7) THEN 1 ELSE 0 END ) as Weekday_Trips,
sum(Case when dayofweek(t.start_time) IN (1,7) THEN 1  ELSE 0 END ) as Weekend_trips, 
count(*) as Total_rides

from trips_data t
Join stations_data s ON t.Start_Station_ID = s.station_id
group by 1
order by station_name;

-- Time wise peak in a day 

Select 
Case when dayofweek(Start_time) IN (1,7)  THEN 'Weekend' Else 'Weekday' END as Day_type,
count(*) as Total_Rides,
avg(timestampdiff(minute, start_time, end_time)) as Avg_Trip_Duration,
Case when hour(Start_time) between 6 and 9 Then 'Morning_Peak'
	 when hour(start_time) between 10 and 16 Then 'Afternoon_Peak'
     when hour(start_time) between 17 and 20 then 'Evening_Peak' 
     Else 'Night'
END as Time_period
from trips_data
group by 1,4
order by 1,4;


--------------------------------------------------------------------------------------------------------------------------
-- Q10. How does net bike usage vary across stations based on arrivals and departures?

select * from trips_data;


select Start_station_id, count(*) as Total_departures
from trips_data
group by 1;

select end_station_id, count(*) as Total_arrival
from trips_data
group by 1;

with Departures as (
select Start_station_id, count(*) as Total_departures
from trips_data
group by 1
),
  Arrivals as (
select end_station_id, count(*) as Total_arrival
from trips_data
group by 1
)

select coalesce(d.start_station_id, a.end_station_id) as station, 
	   coalesce(a.Total_arrival,0) as Total_Arrivals,
       coalesce(d.Total_departures,0) as Total_departures,
       abs(coalesce(a.Total_arrival,0) - coalesce(d.Total_departures,0)) as Net_Usage
from Arrivals a 
JOIN Departures d ON d.start_station_id= a.end_station_id
order by station;
---------------------------------------------------------------------------------------------------------------------------------------

-- Q11. How do peak-hour trips compare to off-peak trips in terms of duration and distance?

select * from trips_data;

with cte1 as(
select Case when hour(start_time) between 8 and 11 OR hour(start_time) between 17 and 20 THEN 'Peak Hours' ELSE 'Off-Peak Hours' END AS Time_period, 
		Trip_Duration_Min, 
        round(Distance_KM,2) as Distance_covered
from trips_data
)
select Time_period, round(avg(Trip_Duration_min),2) as Avg_Trip_Duration, round(avg(Distance_covered),2) as Avg_Trip_Distance, 
		Case when Time_period = 'Peak Hours' THEN 'Commute' ELSE 'Leisure' END as Primary_Ride_type
from cte1
group by 1;

-- Here the data has been provided in structure manner but when there will be discrepancy in the data then we will be able to see the actual difference. 

-------------------------------------------------------------------------------------------------------------------------------------------------------------

-- Q12. Which stations experience peak-hour demand patterns that differ from standard commuter trends?

select * from stations_data; #station_id
select * from trips_data; #start_station_id

with hourly_station_usage as(
select s.station_name, hour(t.Start_time) as hour_of_day, count(*) as Total_ride
from stations_data s
join trips_data t ON s.station_id = t.start_station_id 
group by 1,2
),
 
ranked_station_usage as(
select station_name, hour_of_day,Total_ride, 
	RANK() over(partition by station_name order by Total_ride DESC) as usage_rank
from hourly_station_usage
),
-- select * from ranked_station_usage;

station_peak as (
select station_name, hour_of_day, total_ride, 
	Case when hour_of_day not between 7 and 9 or hour_of_day not between 17 and 19 THEN 'Yes' ELSE 'No' END as Unusual_Peak_Pattern
From ranked_station_usage
where usage_rank = 1
)

-- select * from station_peak;

select Station_Name as Station_Name, hour_of_day as Peak_Usage_Hours, Total_ride as Total_Ride_During_Peak, Unusual_Peak_Pattern
from station_peak
where Unusual_Peak_Pattern= 'Yes'
order by total_ride_during_peak desc;

-- The reason we have assigned rank and partition by station name is because when we choose rank=1 it will provide only the busiest hour for each station
-- We are using NOT BETWEEN because we want unsual pattern

---------------------------------------------------------------------------------------------------------------------------------------------

-- Q13. How does ride behavior differ across user types?

select * from trips_data;

select ride_type, round(avg(trip_duration_min),2) as Avg_Duration, round(avg(distance_km),2) as Avg_Distance, count(*) as Total_trips
from trips_data
group by 1;
---------------------------------------------------------------------------------------------------------------------------------------------

-- Q14. Which user segments ride most frequently, and how does this relate to lifetime engagement?

select * from trips_data;
select * from users_data;

select user_id, count(*) as Total_Trips
from trips_data
group by 1;

select user_id, ride_type, count(*) as Total_trips, round(sum(distance_KM),2) as Total_KM
from trips_data
group by 1,2
Order by Total_Trips Desc, Total_KM desc;  # This order by because- we need high frequency users means no.of trips and total distance should be more.

-------------------------------------------------------------------------------------------------------------------------------------------------------

-- Q15. How do users vary in their preference for time-of-day travel?

select * from trips_data;

describe trips_data;

--  As start time is in text format we will use hour()

select date_format(Start_time, '%H') as hour_of_day,  ride_type, count(*) as Trip_count
from trips_data
group by 1,2
order by hour_of_day ;

---------------------------------------------------------------------------------------------------------------------------------------------

-- Q16. What are the most common types of bike issues, and do they vary by season or location?

select * from maintenance_data;
select * from weather_data;
select * from trips_data;
select* from stations_data;

show columns from maintenance_data;

select issue_reported, count(*) as Total_occurences
from maintenance_data
group by 1
order by total_occurences desc;

-- Most frequent maintenance issue is flat tire. 
-- Now season column is not defined here so we will have to assume some condition 

with seasons_data as (
	select issue_reported, bike_id, 
    Case When Month(Maintenance_date) IN (12,1,2) THEN 'Winter'
		 When month(maintenance_date) IN (3,4,5) THEN 'Summer'
         WHEN month(maintenance_date) IN (6,7,8,9) THEN 'Monsoon'
         ELSE 'Post-Monsoon'
	 END as Peak_season
	 from maintenance_data
),
-- select * from seasons_data;

/*select peak_season, issue_reported, count(*) as total_occurences
from seasons_data
group by 1,2
order by total_occurences desc;

here with this query we can see that Monsoon has highest maintenance record with Flat tire and Brake issue will be most frequent issues with bikes.

*/

Issue_count  as (
select issue_reported, count(*) as Total_Occurences
from maintenance_data
group by 1
),

-- select * from issue_count;

#station_id - start_station_id, bike_id

Station_count as (
  select m.issue_reported, s.station_id, s.station_name ,count(*) as Station_issues, row_number() over(partition by issue_reported order by count(*)  desc) as rn
  from stations_data as s
  join trips_data t ON s.station_id = t.start_station_id
  join maintenance_data m ON t.bike_id = m.bike_id
  group by 1,2,3
),

-- select * from station_count;

Season_count as (
	select issue_reported, peak_Season, count(*) as season_issues, row_number() over(partition by issue_reported order by count(*) desc) as rn
    from seasons_data
    group by 1,2
)
-- select * from season_count;

select i.issue_reported, i.total_occurences, s.station_name as Most_affected_stations, p.peak_season 
from issue_count i 
join station_count s ON i.issue_reported = s.issue_reported AND s.rn=1
join season_count p ON i.issue_reported = p.issue_reported AND p.rn=1
order by i.total_occurences desc;

-- This answer is not accurate please ignore this one

---------------------------------------------------------------------------------------------------------------------------------

-- Q17. How does maintenance downtime affect bike availability at stations?
 -- join maintenance, trip and station 
 
 select * from stations_data;
 
 select *
 from maintenance_data m
 join trips_data t ON m.bike_id = t.bike_id
 join stations_data s ON t.start_station_id = s.station_id;
 
 
 with station_bikes as (
	select s.Station_ID, s.station_name, count(DISTINCT t.Bike_ID) as Total_Bikes
	from stations_data s
    JOIN trips_data t ON s.station_id= t.start_station_id OR s.station_id = t.end_station_id
	group by 1,2
 ),
-- select * from station_bikes;
 Maintenance_bikes as (
	select s.station_id, count(DISTINCT m.Bike_ID) as Maintenance_Bikes
    from stations_data s
    JOIN trips_data t ON s.station_id = t.start_station_id OR s.station_id = t.end_station_id
    JOIN maintenance_data m ON t.bike_id = m.bike_id
    group by 1
 )
-- select * from maintenance_bikes;
/*
select *
from station_bikes sb 
join maintenance_bikes mb ON sb.station_id = mb.station_id;
*/
select sb.station_name as Station_Name, mb.maintenance_bikes as Bikes_In_Maintenance, 
	round(Coalesce(mb.maintenance_bikes,0)/NULLIF(sb.Total_bikes,0)*100,2) as Fleet_Affected	
from station_bikes sb 
join maintenance_bikes mb ON sb.station_id = mb.station_id
order  by fleet_Affected desc;

select * from maintenance_data;

select count(distinct bike_id) 
from maintenance_data;

select count(distinct bike_id) 
from trips_data;

select *	
from station_bikes sb 
join maintenance_bikes mb ON sb.station_id = mb.station_id;

-- Due to same distinct values of maintenance and trips data we are having fleet_affected as 100%

----------------------------------------------------------------------------------------------------------------------------

--  Q18. How does maintenance history correlate with trip characteristics, and can we identify problem trends?

select * from trips_data;

/*
select t.bike_id, round(avg(t.distance_km),2) as Avg_Trip_Distance, round(avg(t.trip_duration_min),2) as Avg_Trip_Duration, count(m.bike_id) as	Maintenance_count
from trips_data t
left join maintenance_data m ON t.bike_id = m.Bike_ID
group by 1
order by maintenance_count desc , avg_trip_distance desc;

This query is incorrect as way to count maintenance is incorrect. When we join tables here and lets there 3 records in 1st table and 2 records in second 
then it will create 6 records which will inflate the count of maintenance
To avoid such things we have to use CTE's
*/

with trip_analysis as (
	select bike_id, round(avg(distance_km),2) as Avg_trip_distance, round(avg(trip_duration_min),2) as Avg_trip_duration
    from trips_data
    group by 1
),

 maintenance_analysis as (
	select bike_id, count(*) as maintenance_count
    from maintenance_data
    group by 1
)

select ta.bike_id as Bike_id, ta.avg_trip_distance as Avg_trip_distance , ta.avg_trip_duration as Avg_trip_duration, COALESCE(ma.maintenance_count,0) as Maintenance_count
from trip_analysis ta
left join maintenance_analysis ma ON ta.bike_id= ma.bike_id;