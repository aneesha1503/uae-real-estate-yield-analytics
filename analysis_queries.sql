USE uae_real_estate_db;
-- 1. Average Price per SqFt and Gross Rental Yield by Emirate
SELECT 
    Emirate,
    COUNT(*) AS Total_Listings,
    ROUND(AVG(Price_Per_SqFt), 0) AS Avg_Price_Per_SqFt,
    ROUND(AVG(Gross_Rental_Yield_Pct), 2) AS Avg_Rental_Yield_Pct
FROM uae_real_estate_2026
GROUP BY Emirate
ORDER BY Avg_Rental_Yield_Pct DESC;

-- 2. Top Developers Ranked by Average Gross Rental Yield
SELECT 
    Developer,
    COUNT(*) AS Properties_Analyzed,
    ROUND(AVG(Price_AED), 0) AS Avg_Property_Price_AED,
    ROUND(AVG(Gross_Rental_Yield_Pct), 2) AS Avg_Yield_Pct
FROM uae_real_estate_2026
GROUP BY Developer
ORDER BY Avg_Yield_Pct DESC;

-- 3. High-Yield Budget Filter: Properties Under 1.6M AED with Yield >= 7.5%
SELECT 
    Property_ID, Emirate, Community, Developer, Property_Type, Status,
    Price_AED, Gross_Rental_Yield_Pct
FROM uae_real_estate_2026
WHERE Price_AED <= 1600000
  AND Gross_Rental_Yield_Pct >= 7.5
ORDER BY Gross_Rental_Yield_Pct DESC;

-- 4. Ready vs. Off-Plan Investment Comparison
SELECT 
    Status,
    COUNT(*) AS Unit_Count,
    ROUND(AVG(Price_AED), 0) AS Avg_Price_AED,
    ROUND(AVG(Gross_Rental_Yield_Pct), 2) AS Avg_Yield_Pct
FROM uae_real_estate_2026
GROUP BY Status;

-- 5. Rental Yield Performance by Property Type
SELECT 
    Property_Type,
    COUNT(*) AS Total_Units,
    ROUND(AVG(Price_Per_SqFt), 0) AS Avg_SqFt_Rate,
    ROUND(AVG(Gross_Rental_Yield_Pct), 2) AS Avg_Yield_Pct
FROM uae_real_estate_2026
GROUP BY Property_Type
ORDER BY Avg_Yield_Pct DESC;

-- 6. Developer Payment Plan Flexibility Breakdown
SELECT 
    Payment_Plan,
    COUNT(*) AS Available_Projects,
    ROUND(AVG(Price_AED), 0) AS Avg_Entry_Price_AED
FROM uae_real_estate_2026
GROUP BY Payment_Plan
ORDER BY Available_Projects DESC;