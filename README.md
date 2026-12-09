# UAE Real Estate Investment & Rental Yield Analytics

## Overview
An exploratory data analysis and interactive Power BI dashboard examining property pricing, payment plan structures, and gross rental yields across **Dubai, Abu Dhabi, and Sharjah** across 10 major UAE developers (Emaar, Sobha, Aldar, Nakheel, Binghatti, Danube, Wasl, Arada, Azizi, and Reportage).

## Dashboard Preview
![UAE Real Estate Dashboard Preview](dashboard_preview.png)

## Business Questions Answered (via SQL & Power BI)
1. How do average price per sq. ft. and gross rental yield compare across Emirates?
2. Which developers offer the highest average gross rental yields vs. prime capital appreciation?
3. Which budget-friendly properties (under 1.6M AED) deliver 7.5%+ gross rental yield?
4. How do **Ready** vs. **Off-Plan** properties compare on entry price and rental yield?
5. How do yields differ across Apartments, Townhouses, and Villas?

## Tools & Workflow
- **Data & Metric Engineering:** Excel / Google Sheets (`Price_Per_SqFt`, `Gross_Rental_Yield_Pct`)
- **Database & Querying:** MySQL Workbench (`GROUP BY`, `AVG`, `ROUND`, conditional filtering)
- **Interactive BI:** Power BI Desktop (KPI cards, slicers for Emirate/Developer/Status, bar/column charts, and summary table)

## Key Takeaways
- Mid-market communities and developers (such as JVC, Aljada, Binghatti, Danube, and Arada) tend to offer stronger gross rental yields alongside flexible payment plans, while prime/coastal areas command higher price-per-sq-ft valuations.
- Filtering by emirate, developer, handover status, and yield helps narrow down options faster than scanning raw listings manually.
