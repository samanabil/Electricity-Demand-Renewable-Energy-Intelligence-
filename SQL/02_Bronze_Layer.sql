
USE ElectricityDW;
GO

-- Raw hourly electricity data
IF OBJECT_ID('Bronze.ElectricityHourlyRaw', 'U') IS NULL
BEGIN
    CREATE TABLE Bronze.ElectricityHourlyRaw
    (
        UtcTimestamp NVARCHAR(30),
        LocalTimestamp NVARCHAR(35),
        LoadMW DECIMAL(12,4),
        SolarGenerationMW DECIMAL(12,4),
        WindGenerationMW DECIMAL(12,4)
    );
END;
GO

-- Raw daily weather data
IF OBJECT_ID('Bronze.WeatherDailyRaw', 'U') IS NULL
BEGIN
    CREATE TABLE Bronze.WeatherDailyRaw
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
