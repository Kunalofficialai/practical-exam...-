
# ✈️ Route Profitability Dashboard – Power BI

## 📌 Project Overview
The **Route Profitability Dashboard** is an interactive Power BI project designed to analyze airline route performance, revenue, operating costs, profit, and passenger occupancy.

This dashboard helps identify the most profitable flight routes and understand monthly profitability trends through interactive visualizations and filters.

## 🎯 Project Objectives
- Identify the Top 10 most profitable routes.
- Analyze Origin and Destination locations using a map.
- Track monthly profit trends.
- Monitor average aircraft occupancy rates.
- Compare revenue and costs across different routes.
- Provide interactive filtering for better analysis.

## 📊 Dashboard Visualizations

### 1. Bar Chart – Top 10 Profitable Routes
- Displays the top 10 routes based on total profit.
- Helps identify the highest-performing routes.

### 2. Map – Origin & Destination
- Visualizes flight routes between origin and destination locations.
- Uses latitude and longitude wherever available.

### 3. Line Chart – Monthly Profit Trend
- Shows monthly profit performance.
- Helps identify seasonal trends and profitability changes.

### 4. Gauge / Donut Chart – Average Occupancy Rate
- Displays the average passenger occupancy percentage.
- Helps monitor aircraft utilization.

### 5. Stacked Column Chart – Cost vs Revenue
- Compares total revenue and operating costs for each route.
- Helps evaluate route profitability.

## 🎛️ Interactive Slicers / Filters

The dashboard includes the following interactive filters:

- **AircraftType** – Filter by aircraft category.
- **Flight Month** – Analyze performance by month.
- **RouteCode** – View profitability for individual routes.

## 📈 Key Performance Indicators (KPIs)

- Total Revenue
- Total Cost
- Total Profit
- Average Occupancy Rate
- Total Routes
- Most Profitable Route

## 🛠️ Tools & Technologies

- Microsoft Power BI
- Microsoft Excel
- SQL
- DAX
- Data Visualization
- Data Cleaning & Transformation

## 📂 Project Structure

```text
Route-Profitability-Dashboard/
│
├── Dataset/
│   └── airline_dataset.csv
│
├── SQL/
│   └── route_analysis.sql
│
├── Dashboard/
│   └── Route_Profitability.pbix
│
├── Screenshots/
│   └── dashboard_preview.png
│
└── README.md
```

## 💡 Business Insights

This dashboard helps airline management:

1. Identify profitable and loss-making routes.
2. Understand monthly revenue and profit patterns.
3. Improve aircraft utilization.
4. Monitor operational costs.
5. Make data-driven decisions about route planning.

## 🚀







SkyRoutes – Route Profitability Analysis Project
Complete Project Summary
 Excel & Power BI


Bhai, neeche aapke complete project ka summary diya hai. Isko aap apne college assignment, project report, GitHub README aur interview/viva mein use kar sakte ho.
1. Project Overview
Project Name: SkyRoutes – Airline Route Profitability Dashboard

Project Domain: Aviation / Airline Data Analytics

Main Objective: Airline flights ke revenue, operational cost, profit, passenger occupancy aur route performance ko analyze karna.

Is project mein airline ke flight data ko analyze karke identify kiya gaya hai ki:
- Kaun-se flight routes sabse zyada profitable hain.
- Kis month mein sabse zyada profit generate hua.
- Aircraft ka occupancy rate kitna hai.
- Revenue aur operational cost mein kitna difference hai.
- Origin aur destination airports ka geographical distribution kya hai.
2. Dataset Overview
Aapki original Excel dataset mein 7 sheets hain.
Sheet	Description
FactFlights	Main flight transaction data
DimDate	Date and calendar details
DimRoute	Route information
DimAircraft	Aircraft categories
DimAirport	Airport location details
RouteCoordinates	Origin-destination coordinates
RouteSummary	Route-wise performance summary
Dataset statistics:
1,000
Total flight records
24
Unique routes
4
Aircraft types
12
Months of data
Data period: January 2025 – December 2025.
3. Key Performance Indicators (KPIs)
Dataset ke actual calculations ke according:
KPI	Result
Total Revenue	₹103.00 Crore
Total Operational Cost	₹6.30 Crore
Total Profit	₹96.71 Crore
Average Occupancy	78.72%
Total Flights	1,000
Total Routes	24
Note: Figures original dataset ke sum aur weighted occupancy calculation par based hain. Ye supplied dataset ke analytical results hain.
4. Dashboard Visualizations
Aapke assignment ke Part 2 mein ye five major charts required hain.
Chart 1 – Top 10 Most Profitable Routes
rdcaviation.com
Purpose:
- Identify the top 10 profitable flight routes.
- Compare route-wise profit.
- Find the highest revenue-generating routes.
Top 5 routes based on actual profit:
Route	Total Profit
BOM–DEL	₹5.18 Cr
CCU–DEL	₹4.99 Cr
BLR–BOM	₹4.77 Cr
BOM–MAA	₹4.72 Cr
MAA–BOM	₹4.70 Cr
Chart 2 – Origin & Destination Map
public.tableau.com
Purpose:
- Display flight origin and destination.
- Use airport latitude and longitude.
- Understand geographical route distribution.
Dataset mein RouteCoordinates sheet available hai, isliye map visualization ke liye coordinates milte hain.
Chart 3 – Monthly Profit Trend
linkedin.com
Purpose:
- Analyze monthly profit.
- Identify high-performing months.
- Understand seasonal profit changes.
Important insight: December 2025 generated the highest monthly profit, approximately ₹10.08 crore.
Chart 4 – Average Occupancy Rate
slideshare.net
Purpose:
- Analyze aircraft seat utilization.
- Compare seats sold against seats available.
- Monitor passenger occupancy.
78.72%
Average Occupancy Rate

Weighted occupancy across all flights.
Chart 5 – Revenue vs Cost per Route
linkedin.com
Purpose:
- Compare route-wise revenue and operational costs.
- Identify profitable routes.
- Understand cost distribution.
5. Interactive Slicers / Filters
Assignment ke according 3 important filters:
Filter	Purpose
AircraftType	Select aircraft category
Flight Month	Select specific month
RouteCode	Select individual route
In Power BI, these should be implemented as interactive slicers connected to all relevant visuals.
6. Tools & Technologies
Technology	Usage
Microsoft Excel	Dataset and data preparation
SQL	Data analysis and queries
Power BI	Interactive dashboard
Power Query	Data cleaning and transformation
DAX	KPI and calculated measures
Charts & Maps	Data visualization
7. Business Insights
Dataset se kuch important findings:
1. Most profitable route: BOM–DEL generated approximately ₹5.18 crore profit.
2. Best month: December 2025 generated approximately ₹10.08 crore profit.
3. Occupancy: Overall occupancy was 78.72%.
4. Aircraft performance: Airbus A320 recorded the highest total profit among aircraft categories.
5. Route analysis: The top 10 routes can help management identify strong-performing routes.
8. Important DAX Measures for Power BI
Ye measures aap Power BI mein create kar sakte ho:

Total Revenue
Total Revenue =
SUM(FactFlights[Revenue])
Total Cost
Total Cost =
SUM(FactFlights[OperationalCost])
Total Profit
Total Profit =
SUM(FactFlights[Profit])
Average Occupancy
Average Occupancy =
DIVIDE(
    SUM(FactFlights[SeatsSold]),
    SUM(FactFlights[SeatsAvailable]),
    0
)
Total Flights
Total Flights =
DISTINCTCOUNT(FactFlights[FlightID])
Top 10 Routes

Route Rank =
RANKX(
    ALL(DimRoute[RouteCode]),
    [Total Profit],
    ,
    DESC
)
Visual filter mein Route Rank less than or equal to 10 set kar sakte hain.
9. Final Project Conclusion
The SkyRoutes Route Profitability Analysis project provides a data-driven approach to understanding airline business performance.

By analyzing flight records, revenue, operational costs, occupancy rates and route profitability, the dashboard helps identify profitable routes and monitor business performance.

The project demonstrates practical applications of Excel, SQL, Power BI, Power Query, DAX and data visualization in real-world business analytics.
10. Project File
SkyRoutes Route Profitability Charts

Excel dashboard with five charts and KPI summary
Download Project Dashboard
One important clarification: Ye Excel dashboard hai. Isme coordinate scatter chart hai, actual geographical route map nahi; aur dropdown filters abhi Power BI-style connected slicers nahi hain. Actual .pbix banane ke liye Power BI Desktop mein visuals, relationships aur slicers configure karke file save karni hogi.

Bhai, viva mein project explain karne ke liye sabse important line:

"My project focuses on analyzing airline route profitability using flight-level data. It helps identify the most profitable routes, track monthly profit trends, evaluate aircraft occupancy and compare revenue against operational costs through interactive dashboards."
