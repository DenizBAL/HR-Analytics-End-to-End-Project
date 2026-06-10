--------------- Veri Temizleme ve Manipülasyon
CREATE VIEW v_HR_Master_Report AS
-- Age Segmentation (Yaş gruplaması)
SELECT 
    E.EmployeeID,
    E.FirstName + ' ' + E.LastName AS FullName,
    E.Gender,
    E.Age,
    CASE 
        WHEN E.Age < 25 THEN '25 Yaş Altı'
        WHEN E.Age BETWEEN 25 AND 34 THEN '25-34 Yaş Grubu'
        WHEN E.Age BETWEEN 35 AND 44 THEN '35-44 Yaş Grubu'
        WHEN E.Age BETWEEN 45 AND 54 THEN '45-54 Yaş Grubu'
        ELSE '55 Yaş Üstü Grubu'
    END AS AgeGroup,
-- Attrition (İşe devamlılık) Okunurluğu.
    E.Department,
    E.JobRole,
    E.Salary,
    CASE 
        WHEN E.Attrition = 1 THEN 'İşten Ayrıldı.'
        WHEN E.Attrition = 0 THEN 'Devam Ediyor.'
        ELSE 'Bilinmiyor'
    END AS AttritionStatus,
-- Salary Segmentation (Maaş Gruplaması)
    CASE
        WHEN E.Salary<50000 THEN 'Düşük Maaş Bandı'
        WHEN E.Salary BETWEEN 50000 AND 120000 THEN ' Orta Maaş Bandı'
        ELSE 'Yüksek Maaş Bandı'
    END AS SalaryGroup,
-- Status (Kidem Analizi)
    E.YearsAtCompany,
    CASE
        WHEN E.YearsAtCompany<=1 THEN 'Çaylak (0-1 Yıl)'
        WHEN E.YearsAtCompany BETWEEN 2 AND 5 THEN 'Kıdemli (2-5 Yıl)'
        ELSE 'Demirbaş (5+ Yıl)'
    END AS StatusGroup,
-- Over Time (Mesai Durumu)
    E.OverTime,
    CASE
        WHEN E.OverTime = '1' THEN 'Mesai Yapıyor'
        ELSE 'Mesai Yapmıyor'
    END AS OverTimeStatus,
-- Mantıksal AND ile Risk Endeksi Türetme (Gelişmiş Analiz)
    E.YearsSinceLastPromotion,
    CASE 
        WHEN E.YearsSinceLastPromotion >= 3 AND PR.JobSatisfaction <= 2 THEN 'Yüksek İstifa Riski'
        ELSE 'Stabil / Düşük Risk'
    END AS TurnoverRiskStatus,
    PR.ReviewDate,
    PR.EnvironmentSatisfaction,
    PR.JobSatisfaction,
    PR.WorkLifeBalance
FROM dbo.Employee E
LEFT JOIN dbo.PerformanceRating PR ON E.EmployeeID = PR.EmployeeID;
