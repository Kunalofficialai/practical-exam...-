-- SkyRoutes Airlines SQL Analysis (SQLite)
-- Profit = Revenue - OperationalCost

-- 1. Top 10 most frequent routes
SELECT RouteCode, Origin, Destination, COUNT(DISTINCT FlightID) AS TotalFlights
FROM AirlineRoutesData
GROUP BY RouteCode, Origin, Destination
ORDER BY TotalFlights DESC, RouteCode
LIMIT 10;

-- 2. Average revenue, cost and profit per route
SELECT RouteCode,
 ROUND(AVG(Revenue),2) AS AvgRevenue,
 ROUND(AVG(OperationalCost),2) AS AvgOperationalCost,
 ROUND(AVG(Revenue-OperationalCost),2) AS AvgProfit
FROM AirlineRoutesData
GROUP BY RouteCode
ORDER BY AvgProfit DESC;

-- 3. Underperforming routes (negative average profit)
SELECT RouteCode,
 ROUND(AVG(Revenue),2) AS AvgRevenue,
 ROUND(AVG(OperationalCost),2) AS AvgOperationalCost,
 ROUND(AVG(Revenue-OperationalCost),2) AS AvgProfit,
 COUNT(*) AS TotalFlights
FROM AirlineRoutesData
GROUP BY RouteCode
HAVING AVG(Revenue-OperationalCost) < 0
ORDER BY AvgProfit;

-- 4. Seat occupancy by route
SELECT RouteCode, SUM(SeatsSold) AS TotalSeatsSold,
 SUM(SeatsAvailable) AS TotalSeatsAvailable,
 ROUND(100.0*SUM(SeatsSold)/NULLIF(SUM(SeatsAvailable),0),2) AS SeatOccupancyPct
FROM AirlineRoutesData
GROUP BY RouteCode
ORDER BY SeatOccupancyPct DESC;

-- 5. Monthly profit trend per route
SELECT strftime('%Y-%m',FlightDate) AS FlightMonth, RouteCode,
 ROUND(SUM(Revenue-OperationalCost),2) AS MonthlyProfit,
 COUNT(DISTINCT FlightID) AS TotalFlights
FROM AirlineRoutesData
GROUP BY strftime('%Y-%m',FlightDate), RouteCode
ORDER BY FlightMonth, RouteCode;

-- 6. Domestic vs international profitability.
-- Dataset has no country column and contains only Indian city pairs.
-- This airport mapping therefore classifies all supplied rows as Domestic.
WITH airport_country AS (
 SELECT 'Mumbai' City,'India' Country UNION ALL SELECT 'Delhi','India'
 UNION ALL SELECT 'Bengaluru','India' UNION ALL SELECT 'Chennai','India'
 UNION ALL SELECT 'Hyderabad','India' UNION ALL SELECT 'Kolkata','India'
 UNION ALL SELECT 'Ahmedabad','India' UNION ALL SELECT 'Goa','India'
 UNION ALL SELECT 'Pune','India' UNION ALL SELECT 'Kochi','India'
),
classified AS (
 SELECT f.*,o.Country AS OriginCountry,d.Country AS DestinationCountry,
 CASE WHEN o.Country IS NULL OR d.Country IS NULL THEN 'Unknown'
      WHEN o.Country=d.Country THEN 'Domestic' ELSE 'International' END AS RouteType
 FROM AirlineRoutesData f
 LEFT JOIN airport_country o ON f.Origin=o.City
 LEFT JOIN airport_country d ON f.Destination=d.City
)
SELECT RouteType, COUNT(DISTINCT FlightID) AS TotalFlights,
 ROUND(SUM(Revenue),2) AS TotalRevenue,
 ROUND(SUM(OperationalCost),2) AS TotalOperationalCost,
 ROUND(SUM(Revenue-OperationalCost),2) AS TotalProfit,
 ROUND(AVG(Revenue-OperationalCost),2) AS AvgProfitPerFlight
FROM classified
GROUP BY RouteType
ORDER BY TotalProfit DESC;

-- 7. Rank routes by revenue per minute of flight duration
WITH route_metrics AS (
 SELECT RouteCode, SUM(Revenue) AS TotalRevenue,
 SUM(FlightDurationMins) AS TotalFlightMinutes,
 SUM(Revenue)/NULLIF(SUM(FlightDurationMins),0) AS RevenuePerMinute
 FROM AirlineRoutesData GROUP BY RouteCode
)
SELECT RouteCode, ROUND(TotalRevenue,2) AS TotalRevenue, TotalFlightMinutes,
 ROUND(RevenuePerMinute,2) AS RevenuePerMinute,
 RANK() OVER (ORDER BY RevenuePerMinute DESC) AS RevenuePerMinuteRank
FROM route_metrics
ORDER BY RevenuePerMinuteRank, RouteCode;

-- Extra: overall KPIs
SELECT COUNT(DISTINCT FlightID) AS TotalFlights,
 ROUND(SUM(Revenue),2) AS TotalRevenue,
 ROUND(SUM(OperationalCost),2) AS TotalOperationalCost,
 ROUND(SUM(Revenue-OperationalCost),2) AS TotalProfit,
 ROUND(100.0*SUM(SeatsSold)/NULLIF(SUM(SeatsAvailable),0),2) AS OverallSeatOccupancyPct,
 ROUND(AVG(FlightDurationMins),2) AS AvgFlightDurationMins
FROM AirlineRoutesData;
