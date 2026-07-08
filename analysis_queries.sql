-- 1 On Time Delivery By Plant
SELECT pl.PlantName, pl.Region,
       COUNT(*) AS TotalOrders,
       ROUND(100.0 * SUM(CASE WHEN o.OnTime THEN 1 ELSE 0 END) / COUNT(*), 1) AS OnTimePct,
       ROUND(AVG(o.DelayDays), 2) AS AvgDelayDays,
       ROUND(SUM(o.OrderValue_INR)/1e5, 1) AS TotalOrderValue_LakhINR
FROM production_orders o JOIN plants pl ON o.PlantID = pl.PlantID
GROUP BY pl.PlantName, pl.Region
ORDER BY OnTimePct ASC;

-- 2 Downtime By Reason And Plant
SELECT pl.PlantName, d.Reason,
       COUNT(*) AS Events,
       SUM(d.DowntimeMinutes) AS TotalMinutes,
       ROUND(SUM(d.DowntimeMinutes)/60.0, 1) AS TotalHours
FROM downtime_log d JOIN plants pl ON d.PlantID = pl.PlantID
GROUP BY pl.PlantName, d.Reason
ORDER BY TotalMinutes DESC;

-- 3 Downtime Vs Delay Correlation
WITH dt AS (
  SELECT PlantID, ROUND(SUM(DowntimeMinutes)/60.0, 1) AS PlantDowntimeHours
  FROM downtime_log GROUP BY PlantID
),
ord AS (
  SELECT PlantID, ROUND(AVG(DelayDays), 2) AS AvgDelayDays,
         ROUND(100.0 * SUM(CASE WHEN OnTime THEN 1 ELSE 0 END) / COUNT(*), 1) AS OnTimePct
  FROM production_orders GROUP BY PlantID
)
SELECT pl.PlantName, dt.PlantDowntimeHours, ord.AvgDelayDays, ord.OnTimePct
FROM plants pl JOIN dt ON pl.PlantID = dt.PlantID JOIN ord ON pl.PlantID = ord.PlantID
ORDER BY dt.PlantDowntimeHours DESC;

-- 4 Defect Rate By Plant
SELECT pl.PlantName,
       ROUND(100.0 * SUM(o.DefectQty) / SUM(o.PlannedQty), 2) AS DefectRatePct,
       SUM(o.DefectQty) AS TotalDefectiveUnits
FROM production_orders o JOIN plants pl ON o.PlantID = pl.PlantID
GROUP BY pl.PlantName
ORDER BY DefectRatePct DESC;

-- 5 Revenue At Risk From Delay
SELECT pl.PlantName,
       ROUND(SUM(CASE WHEN NOT o.OnTime THEN o.OrderValue_INR ELSE 0 END)/1e5, 1) AS DelayedOrderValue_LakhINR,
       COUNT(CASE WHEN NOT o.OnTime THEN 1 END) AS DelayedOrders
FROM production_orders o JOIN plants pl ON o.PlantID = pl.PlantID
GROUP BY pl.PlantName
ORDER BY DelayedOrderValue_LakhINR DESC;

-- 6 Top Downtime Driver Overall
SELECT Reason, ROUND(100.0*SUM(DowntimeMinutes)/(SELECT SUM(DowntimeMinutes) FROM downtime_log),1) AS PctOfTotalDowntime,
       ROUND(SUM(DowntimeMinutes)/60.0,1) AS TotalHours
FROM downtime_log GROUP BY Reason ORDER BY TotalHours DESC;

