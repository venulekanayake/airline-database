
---Query 1 – Plane Finder

USE airline
SELECT DISTINCT	 p.registration_number,
				 m.model_number,
				 m.model_range AS 'range',
				 (CAST(p.first_class_capacity AS INT) + CAST(p.economy_class_capacity AS INT)) AS 'total_capacity'

FROM plane AS p 
JOIN model AS m ON m.model_number =p.model_number
WHERE (model_range >= 14000) AND ((CAST(p.first_class_capacity AS INT) + CAST(p.economy_class_capacity AS INT)) >= 400)
ORDER BY 'range' DESC 





---Query 2 – Flight Descriptions

USE airline
SELECT CONCAT ('The ', departure_date_time , ' instance of flight ' , flight_number , ' from ' , departure_airport + ' to ' , arrival_airport , ' takes ', DATEDIFF(HOUR,arrival_date_time,departure_date_time),' hours.') AS 'flight_instance_description'

FROM flight_instance_view






--Query 3 – Attendant Comparison

USE airline
SELECT   a.attendant_id,
		(a.first_name + ' ' + a.last_name) AS 'attendant_name',
		DATEDIFF (YEAR,a.hire_date,CURRENT_TIMESTAMP) AS 'attendant_work_years',
		a.mentor_id,
		(m.first_name + ' ' + m.last_name) AS 'mentor_name',
		DATEDIFF (YEAR,m.hire_date,CURRENT_TIMESTAMP) AS 'attendant_work_years'
		
FROM attendant AS a
LEFT JOIN attendant AS m ON m.attendant_id = a.mentor_id 






---Query 4 – Understaffed Flights

USE airline
SELECT  f.flight_instance_id,
		f.flight_number,
		f.departure_date_time AS 'departure_time',
		f.expected_attendants,
		(SELECT COUNT(attendant_id)
				FROM cabin_crew
				WHERE flight_instance_id = f.flight_instance_id ) AS 'rostered_attendants'


FROM flight_instance_view AS f
GROUP BY f.flight_instance_id,
         f.flight_number,
         f.departure_date_time,
         f.expected_attendants

HAVING (SELECT COUNT(attendant_id)
				FROM cabin_crew
				WHERE flight_instance_id = f.flight_instance_id ) < expected_attendants






--Query 5 – Lost Umbrella

USE airline
SELECT *
FROM flight_instance_view
WHERE 
		--Get records of all A380 model airplanes
	   (model_number = 'A380') AND

	   --Get records of flights arrived in Sydney
	   (arrival_airport = 'SYD') AND

	   --Get records from previous 7 days, assuming that the CURRENT_TIME_STAMP = 2021-05-14 (Date of database creation)  for calculation purposes.
	   --2021-05-14 can be replaced by the actual CURRENT-TIME-STAMP for real time records
	   DATEDIFF(DAY,departure_date_time,2021-05-14) < 8 AND

	   --Get records of flights that left in the morning
	   DATEDIFF(MINUTE,departure_date_time,CAST(CAST(CONVERT(DATE,departure_date_time) AS VARCHAR) +' 12:00:00' AS datetime)) > 0 AND

	   --Get records of attendants whose first name or last name has a starting character 'f'
	   flight_instance_id IN 
	   (SELECT c.flight_instance_id FROM cabin_crew AS c WHERE c.attendant_id IN 
	   (SELECT a.attendant_id FROM attendant AS a WHERE a.first_name LIKE 'f%' OR a.last_name LIKE 'f%')) AND
		
		---Get records
		pilot_id = (SELECT pilot_id FROM flight_instance_view WHERE flight_number = 'FN001') AND --FN001 is replaced instead of SA101
					
		-- Get records of flights with attendants atleast 3
		 (SELECT SUM(attendant_id) FROM cabin_crew AS w WHERE flight_instance_id = w.flight_instance_id)  > 2

