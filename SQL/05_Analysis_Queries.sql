
USE ElectricityDW;
GO


SELECT
    ElectricityDate,
    AverageLoadMW,
    PeakLoadMW
FROM Gold.DailyElectricityWeather
ORDER BY ElectricityDate;


SELECT
    ElectricityDate,
    AverageSolarGenerationMW,
    AverageWindGenerationMW,
    RenewableSharePct
FROM Gold.DailyElectricityWeather
ORDER BY ElectricityDate;



SELECT
    YEAR(ElectricityDate) AS Year,
    MONTH(ElectricityDate) AS Month,
    ROUND(AVG(AverageLoadMW), 2) AS MonthlyAverageLoadMW,
    MAX(PeakLoadMW) AS MonthlyPeakLoadMW
FROM Gold.DailyElectricityWeather
GROUP BY
    YEAR(ElectricityDate),
    MONTH(ElectricityDate)
ORDER BY
    Year,
    Month;



SELECT
    ROUND(TemperatureMeanC, 1) AS TemperatureC,
    ROUND(AVG(AverageLoadMW), 2) AS AverageLoadMW
FROM Gold.DailyElectricityWeather
GROUP BY ROUND(TemperatureMeanC, 1)
ORDER BY TemperatureC;


SELECT
    YEAR(ElectricityDate) AS Year,
    MONTH(ElectricityDate) AS Month,
    ROUND(AVG(RenewableSharePct), 2) AS AverageRenewableSharePct
FROM Gold.DailyElectricityWeather
GROUP BY
    YEAR(ElectricityDate),
    MONTH(ElectricityDate)
ORDER BY
    Year,
    Month;
GO
