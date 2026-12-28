
USE ElectricityDW;
GO

-- Create Silver electricity table if it does not exist
IF OBJECT_ID('Silver.ElectricityHourly', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.ElectricityHourly
    (
        UtcTimestamp DATETIME2,
        LocalTimestamp DATETIME2,
        ElectricityDate DATE,
        LoadMW DECIMAL(12,2),
        SolarGenerationMW DECIMAL(12,2),
        WindGenerationMW DECIMAL(12,2)
    );
END;
GO

-- Load electricity data only if Silver is empty
IF NOT EXISTS (SELECT 1 FROM Silver.ElectricityHourly)
BEGIN
    INSERT INTO Silver.ElectricityHourly
    (
        UtcTimestamp,
        LocalTimestamp,
        ElectricityDate,
        LoadMW,
        SolarGenerationMW,
        WindGenerationMW
    )
    SELECT
        CONVERT(DATETIME2, TRY_CONVERT(DATETIMEOFFSET, UtcTimestamp, 127)),
        CONVERT(DATETIME2, TRY_CONVERT(DATETIMEOFFSET,
            STUFF(LocalTimestamp, LEN(LocalTimestamp)-1, 0, ':'), 127)),
        CAST(
            CONVERT(DATETIME2, TRY_CONVERT(DATETIMEOFFSET,
                STUFF(LocalTimestamp, LEN(LocalTimestamp)-1, 0, ':'), 127))
            AS DATE
        ),
        LoadMW,
        SolarGenerationMW,
        WindGenerationMW
    FROM Bronze.ElectricityHourlyRaw
    WHERE TRY_CONVERT(DATETIMEOFFSET, UtcTimestamp, 127) IS NOT NULL
      AND TRY_CONVERT(DATETIMEOFFSET,
          STUFF(LocalTimestamp, LEN(LocalTimestamp)-1, 0, ':'), 127) IS NOT NULL;
END;
GO

-- Create Silver weather table if it does not exist
IF OBJECT_ID('Silver.WeatherDaily', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.WeatherDaily
    (
        WeatherDate DATE,
        TemperatureMeanC DECIMAL(6,2),
        TemperatureMaxC DECIMAL(6,2),
        TemperatureMinC DECIMAL(6,2),
        PrecipitationMM DECIMAL(8,2),
        WindSpeedMaxKmh DECIMAL(6,2)
    );
END;
GO

-- Load weather data only if Silver is empty
IF NOT EXISTS (SELECT 1 FROM Silver.WeatherDaily)
BEGIN
    INSERT INTO Silver.WeatherDaily
    SELECT
        WeatherDate,
        TemperatureMeanC,
        TemperatureMaxC,
        TemperatureMinC,
        PrecipitationMM,
        WindSpeedMaxKmh
    FROM Bronze.WeatherDailyRaw;
END;
GO

-- Verify Silver records
SELECT COUNT(*) AS SilverElectricityRecords
FROM Silver.ElectricityHourly;

SELECT COUNT(*) AS SilverWeatherRecords
FROM Silver.WeatherDaily;
GO
