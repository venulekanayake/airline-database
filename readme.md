# Airline Database Project

## Description
This project implements a relational database for a hypothetical airline.  
It demonstrates the design and querying of airline operational data, including flights, planes, airports, pilots, and attendants.  

## Database Structure
- **Tables**: country, airport, model, plane, pilot, attendant, qualification, flight, flight_instance, cabin_crew  
- **Views**: flight_instance_view, departing_information_view  
- **Relationships**: See the ERD below

## Entity-Relationship Diagram (ERD)
![Airline ERD](airline_erd.png)

## Sample Queries
1. **Plane Finder** – Find planes with range ≥ 14,000 km and total capacity ≥ 400 passengers  
2. **Flight Descriptions** – Generate readable descriptions of flights  
3. **Attendant Comparison** – Compare attendants with their mentors and work experience  
4. **Understaffed Flights** – Identify flights with fewer than expected attendants  
5. **Lost Umbrella** – Complex query filtering by plane, airport, time, and attendants  

## How to Use
1. Run `airline_schema.sql` to create tables and insert sample data.  
2. Run `airline_views.sql` to create views for simplified queries.  
3. Run `airline_queries.sql` to perform analyses and test queries.

## Learning Outcomes
- Relational database design with primary and foreign keys  
- SQL view creation and advanced queries  
- Understanding airline operations data  
- Querying and analyzing relational datasets
