
USE ElectricityDW;
GO

-- Rebuild the Gold analytical table
IF OBJECT_ID('Gold.DailyElectricityWeather', 'U') IS NOT NULL
    DROP TABLE Gold.DailyElectricityWeather;
GO

SELECT
    E.ElectricityDate,
    ROUND(AVG(E.LoadMW), 2) AS AverageLoadMW,
    MAX(E.LoadMW) AS PeakLoadMW,
    ROUND(AVG(E.SolarGenerationMW), 2) AS AverageSolarGenerationMW,
    ROUND(AVG(E.WindGenerationMW), 2) AS AverageWindGenerationMW,
    ROUND(
        100.0 * SUM(E.SolarGenerationMW + E.WindGenerationMW)
        / NULLIF(SUM(E.LoadMW), 0), 2
    ) AS RenewableSharePct,
    W.TemperatureMeanC,
    W.TemperatureMaxC,
    W.TemperatureMinC,
    W.PrecipitationMM,
    W.WindSpeedMaxKmh
INTO Gold.DailyElectricityWeather
FROM Silver.ElectricityHourly E
INNER JOIN Silver.WeatherDaily W
    ON E.ElectricityDate = W.WeatherDate
GROUP BY
    E.ElectricityDate,
    W.TemperatureMeanC,
    W.TemperatureMaxC,
    W.TemperatureMinC,
    W.PrecipitationMM,
    W.WindSpeedMaxKmh;
GO

-- Verify Gold records
SELECT COUNT(*) AS GoldRecords
FROM Gold.DailyElectricityWeather;

-- Preview Gold data
SELECT TOP 10 *
FROM Gold.DailyElectricityWeather
ORDER BY ElectricityDate;
GO
