#Creating and using DB 
Create Database used_car_price;
use used_car_price;

#Creating a table to import the Excel file into
Create table used_cars(
vin varchar(20),
back_legroom DECIMAL(5,2),
bed VARCHAR(50),
bed_height DECIMAL(6,2),
bed_length DECIMAL (6,2),
body_type VARCHAR(50),
cabin VARCHAR(100),
city VARCHAR(100),
city_fuel_economy INT,
combine_fuel_economy INT,
daysonmarket INT,
dealer_zip VARCHAR(20),
description TEXT,
engine_cylinders VARCHAR(50),
engine_displacement DECIMAL(6,2),
engine_type VARCHAR(100),
exterior_color VARCHAR(100),
fleet BOOLEAN,
frame_damaged BOOLEAN,
franchise_dealer BOOLEAN,
franchise_make VARCHAR(100),
front_legroom DECIMAL(5,2),
fuel_tank_volume DECIMAL (6,2),
fuel_type VARCHAR(50),
has_accidents BOOLEAN,
height DECIMAL(6,2),
highway_fuel_economy INT,
horsepower INT,
interior_color VARCHAR(100),
isCab BOOLEAN,
is_certified BOOLEAN,
is_cpo BOOLEAN,
is_new BOOLEAN,
is_oemcpo BOOLEAN,
latitude DECIMAL(10,7),
length DECIMAL(6,2),
listed_date DATETIME,
listing_color VARCHAR(50),
listing_id BIGINT,
longitude DECIMAL (10,7),
main_picture_url TEXT,
major_options TEXT,
make_name VARCHAR(100),
maximum_seating INT,
mileage INT,
model_name VARCHAR(100),
owner_count INT,
power VARCHAR(100),
price DECIMAL(12,2),
salvage BOOLEAN,
savings_amount DECIMAL (12,2),
seller_rating DECIMAL(4,2),
sp_id BIGINT,
sp_name VARCHAR(100),
theft_title BOOLEAN,
torque VARCHAR(100),
transmission VARCHAR(50),
transmission_display VARCHAR(100),
trimId BIGINT,
trim_name VARCHAR(255),
vehicle_damage_category VARCHAR(100),
wheel_system VARCHAR(50),
wheel_system_display VARCHAR(100),
wheelbase DECIMAL (6,2),
width DECIMAL(6,2),
year INT
);

#Working on importing the large dataset
SHOW VARIABLES LIKE 'local_infile'; -- turned off, need to turn on in the following code
SET GLOBAL local_infile = 1;
SET GLOBAL max_allowed_packet = 1073741824;
SHOW VARIABLES LIKE 'max_allowed_packet';
SET GLOBAL net_read_timeout = 600;
SET GLOBAL net_write_timeout = 600;
SET GLOBAL wait_timeout = 600;

LOAD DATA LOCAL INFILE 'E:/Used_Car_Price_Prediction/used_cars_data.csv'
INTO TABLE used_cars
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
# Had to use Command Prompt to import the data. Similar queries as the one above, just a heads-up

#----------------------------------------------------------------------------------------------------------
#Analyze newely imported dataset put a limit due to excessive amount of rows
select * from used_cars limit 10000;

SHOW TABLE STATUS LIKE 'used_cars'; # A total of 8556952 rows 


#----------------------------------------------------------------------------------------------------------
#Creating a table on certain features
DROP TABLE used_cars_clean_1;

CREATE TABLE used_cars_clean_1 AS 
SELECT
listing_id, make_name, model_name, year, mileage, price, fuel_type, transmission, has_accidents, dealer_zip, daysonmarket, vehicle_damage_category, owner_count
FROM used_cars
LIMIT 1000;
SELECT * FROM used_cars_clean_1;

/*Example final set:
How does mileage affect price? -- Completed
How does vehicle age affect price? --Completed
Which manufacturers retain value best over time? -- Completed
What factors influence days on market?*/

#-- Market Price Analysis
SELECT make_name, round(AVG(price),2) as avg_price, COUNT(*) as listings
FROM used_cars_clean_1
GROUP BY make_name
ORDER BY avg_price DESC;

/* How does mileage affect price?
Mileage vs Price relationship */
SELECT 
CASE
WHEN mileage <= 30000 then 'low'
WHEN mileage <= 100000 then 'medium'
ELSE 'high'
END AS mileage_bucket,
ROUND(AVG(price),2) as price
FROM used_cars_clean_1
GROUP BY mileage_bucket;


#How does vehicle age affect price?
SELECT
(2026 - year) as vehicle_age,
ROUND(AVG(price),2) as avg_price 
FROM used_cars_clean_1
GROUP BY vehicle_age
ORDER BY vehicle_age asc;


# Which manufacturer appears to hold its value best after accounting for vehicle age?
SELECT
(2026 - year) as vehicle_age,
make_name,
ROUND(AVG(price),2) as average_price
FROM used_cars_clean_1
GROUP BY make_name, vehicle_age
ORDER BY vehicle_age asc;


#What factors influence days on market?
# A subset of queries to find answers to this question

SELECT daysonmarket, ROUND(avg(price),2) as avg_price
FROM used_cars_clean_1
GROUP BY daysonmarket
ORDER BY daysonmarket asc;

SELECT (2026 - year) as Age, ROUND(avg(price),0) as avg_price
FROM used_cars_clean_1
GROUP BY Age
ORDER BY Age asc;

SELECT (2026 - year) as vehicle_age, ROUND(avg(daysonmarket),0) as avg_days_on_market
FROM used_cars_clean_1
GROUP BY vehicle_age
ORDER BY vehicle_age asc;


## Need to add owner_count to this table
SELECT owner_count, ROUND(avg(daysonmarket),0) as avg_days_on_market
FROM used_cars_clean_1
GROUP BY owner_count
ORDER BY owner_count asc;

#Answer for interview questions: "I grouped vehicles by manufacturer and vehicle age and calculated average prices to analyze depreciation trends. 
#This helped identify brands that appeared to retain value more effectively over time."