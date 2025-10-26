-- CREATION OF DATABASE 
create database superstore;

-- ACCESSING THE DATABSE
use superstore;

-- RETURNING THE FIRST 20 ROWS
select * from sales_data_sample as sdp limit 20;

-- TOTAL NUMBER OF ROWS 2823
select count(*) from sales_data_sample;


-- RETURNS THE FIELD,TYPE,NULL
describe sales_data_sample;


-- RETURNS THE NULL VALUES RESIDING IN STATE FIELD
SELECT *
FROM sales_data_sample
WHERE State IS NULL OR TRIM(State) = '';


-- TO CHECK THE NUMBER OF NULL VALUES PRESENT IN SPECIFIED DIELDS
select 
sum(if(STATE is null or trim(STATE)="",1,0 ))as STATE_MISSING,
sum(if(ADDRESSLINE2 is null or trim(ADDRESSLINE2)="",1,0 )) AS ADDRESS_MISSING,
sum(if(POSTALCODE is null or trim(POSTALCODE)="",1,0 )) AS ADDRESS_MISSING
from sales_data_sample;


-- NULL VALUES ARE UPDATED WITH UNKNOWN
update sales_data_sample set STATE ="UNKNOWN"
where STATE is null or trim(STATE)="";


-- NULL VALUES ARE REPLACED WITH '0'
update sales_data_sample set ADDRESSLINE2 = 0
where ADDRESSLINE2 is null or trim(ADDRESSLINE2)="";


-- NULL VALUES ARE REPLACED WITH '0'
update sales_data_sample set POSTALCODE = 0
where POSTALCODE is null or trim(POSTALCODE)="";


-- RETURNS THE UNIQUE VALUES 
SELECT DISTINCT PRODUCTLINE FROM sales_data_sample;


-- REFINING THE PRODUCTLINE	
UPDATE sales_data_sample 
SET PRODUCTLINE = CASE 
    WHEN LOWER(PRODUCTLINE) LIKE '%motor%' THEN 'Motorcycle'
    WHEN LOWER(PRODUCTLINE) LIKE '%classic%' THEN 'Classic Cars'
    WHEN LOWER(PRODUCTLINE) LIKE '%trucks%' THEN 'Heavy Vehicles'
    WHEN LOWER(PRODUCTLINE) LIKE '%vintage%' THEN 'Vintage Cars'
    WHEN LOWER(PRODUCTLINE) LIKE '%plan%' THEN 'Aeroplane'
    WHEN LOWER(PRODUCTLINE) LIKE '%shi%' THEN 'Ships'
    WHEN LOWER(PRODUCTLINE) LIKE '%tra%' THEN 'Trains'
    ELSE PRODUCTLINE
END;

select distinct STATUS from sales_data_sample;


-- CHECKING PROFIT OF THOSE WHOM THE ORDER HAS SHIPPED AND RESOLVED
SELECT PRODUCTLINE,round(SUM(SALES),2) as PROFIT
FROM sales_data_sample
 where STATUS IN ("Shipped","Resolved")
 group by PRODUCTLINE
 ORDER BY PROFIT DESC;

SELECT * FROM sales_data_sample;