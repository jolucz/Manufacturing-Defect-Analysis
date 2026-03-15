-- Ile produktów z wadami vs bez wad
SELECT COUNT(CASE WHEN DefectStatus =1 then 1 else null end) as defect_high,
COUNT(CASE WHEN DefectStatus =0 then 1 else null end) as defect_low
FROM manufacture;
-- Wynik: high defects = 2723, low defects = 517
-- Wniosek: 84% produktów ma wysoki poziom wad

-- Średni DefectRate według statusu wad
SELECT 
AVG(DefectRate) AS avg_defect_rate, 
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
end as status
FROM manufacture 
GROUP BY status;
-- Wynik: high defects = 2.89, low defects = 2.01
-- Wniosek: produkty z wysokim poziomem wad mają 
-- o 44% wyższy średni wskaźnik defektów

-- Średni DowntimePercentage według statusu wad
SELECT 
AVG(DowntimePercentage) AS avg_downtime,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
END AS status
FROM manufacture 
GROUP BY status;
-- Wynik: high = 2.50, low = 2.49
-- Wniosek: DowntimePercentage nie ma istotnego wpływu 
-- na poziom wad — różnica praktycznie zerowa

--Średnia liczba SafretyIndicates według status
SELECT 
AVG(SafetyIncidents) AS avg_safetyIncidents,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
end as status
FROM manufacture 
GROUP BY status;
-- Wynik high =4.57, low = 4.70
-- Wniosek: brak wyraźnej korelacji między incydentami 
-- bezpieczeństwa a poziomem wad

-- DefectRate vs czas dostawy
SELECT 
AVG(DefectRate) as avg_DefectRate, 
CASE WHEN DeliveryDelay >3 THEN 'long' 
WHEN DeliveryDelay <=3 THEN 'short'
END AS delay_time
FROM manufacture
GROUP BY delay_time;
-- Wynik: long delay = 2.70, short delay = 2.78
-- Wniosek: opóźnienie dostawy nie ma istotnego wpływu 
-- na DefectRate — różnica minimalna

-- Jakość dostawcy vs. wady
SELECT 
AVG(SupplierQuality) AS avg_supquality,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
END AS status
FROM manufacture 
GROUP BY status;
-- Wynik: high = 89.93, low = 89.33
-- Wniosek: jakość dostawcy nie ma istotnego wpływu 
-- na poziom wad — różnica minimalna

-- QualityScore, jak różni się między high/low
SELECT 
AVG(QualityScore) AS avg_QualScore,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
END AS status
FROM manufacture 
GROUP BY status
-- Wynik: high = 79.13, low = 85.44
-- Wniosek: QualityScore ma wyraźny wpływ na poziom wad
-- Produkty z niskim poziomem wad mają o 8% wyższy QualityScore

-- MaintenanceHours, więcej konserwacji sprawia, że jest mniej wad
SELECT 
AVG(MaintenanceHours) AS avg_MainHour,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
END AS status
FROM manufacture 
GROUP BY status;
-- Wynik: high defects = 12.37h, low defects = 6.79h
-- Wniosek: więcej godzin konserwacji koreluje z wyższym 
-- poziomem wad — prawdopodobnie maszyny awaryjne 
-- generują jednocześnie więcej wad i więcej napraw
-- (korelacja nie oznacza przyczynowości)

-- WorkerProductivity, produktywność,a wpływ na wady
SELECT 
AVG(WorkerProductivity) AS avg_WorProd,
CASE WHEN DefectStatus =1 THEN 'high' 
WHEN DefectStatus =0 THEN 'low'
END AS status
FROM manufacture 
GROUP BY status;
-- Wynik: high = 90.03, low = 90.11
-- Wniosek: produktywność pracowników nie ma wpływu 
-- na poziom wad — różnica minimalna
