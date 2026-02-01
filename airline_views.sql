---Creating Flight Instance View

CREATE VIEW flight_instance_view 
AS SELECT i.flight_instance_id,
          i.registration_number,
		  i.flight_number,
          i.pilot_id,
          i.co_pilot_id,
          i.flight_service_manager_id AS 'fsm_id',
          i.departure_date_time,
          i.arrival_date_time,
          m.model_number,
          f.departure_airport_code AS 'departure_airport',
          f.arrival_airport_code AS 'arrival_airport',
		  f.distance_between_airports AS 'distance',
          p.first_name +' '+p.last_name AS 'pilot_name',
          cp.first_name+' '+cp.last_name AS 'copilot_name',
          a.first_name+' '+a.last_name AS 'fsm_name',
		  (CAST(pl.first_class_capacity AS int) + CAST(pl.economy_class_capacity as int))/100 AS 'expected_attendants'

FROM flight_instance AS i 
INNER JOIN plane AS pl ON i.registration_number =pl.registration_number 
INNER JOIN model AS m ON pl.model_number = m.model_number
INNER JOIN flight AS f ON i.flight_number = f.flight_number
JOIN pilot AS p ON i.pilot_id = p.pilot_id 
JOIN pilot AS cp ON i.co_pilot_id = cp.pilot_id
JOIN attendant AS a ON i.flight_service_manager_id =a.attendant_id

--SELECT *		
--FROM flight_instance_view






---Creating departing information view

CREATE VIEW departing_information_view
AS SELECT flight_number,
		  arrival_airport AS 'destination',
		  DATEADD(HOUR, -1, departure_date_time) AS 'boarding_time',
		  model_number AS 'plane'

 FROM flight_instance_view
 ORDER BY departure_date_time offset 0 rows

 --SELECT *
 --FROM departing_information_view