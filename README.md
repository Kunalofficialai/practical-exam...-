# practical-exam...-
SKYROUTES AIRLINES - SQL ANALYSIS

Files: AirlineRoutesData.csv, SkyRoutes_SQL_Analysis.sql, SkyRoutes_Airline_Analysis.db, Results/*.csv

Run: Open the .db in DB Browser for SQLite, choose Execute SQL, open the .sql script and execute the queries. Results are also supplied as CSV files for Excel/Power BI.

Definitions: Profit = Revenue - OperationalCost. Occupancy = total SeatsSold / total SeatsAvailable * 100. Revenue per minute = route total Revenue / route total FlightDurationMins.

Important limitation: The sample dataset has city names only, no country/airport country field, and its listed routes are Indian city pairs. Therefore all recognized rows classify as Domestic; a genuine international comparison requires country metadata. The SQL includes an airport-country mapping CTE that can be extended.

This is synthetic practice data, not actual airline financial data.
