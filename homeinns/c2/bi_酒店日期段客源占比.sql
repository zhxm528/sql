/****************************************************************************************
用途：
    查询指定酒店在指定日期段内，按“客源”汇总后的间夜数占比。

统计口径：
    1. 数据来源表：
       [ManageDB].[dbo].[crs_nazh]

    2. 酒店过滤：
       hotelcd = 'B21002'

    3. 日期过滤：
       rq >= @StartDate
       rq <  @EndDate + 1天
       这样写可以兼容 rq 为 DATETIME 类型的情况，确保包含结束日期当天所有数据。

    4. 客源间夜数：
       tjlb = '客源' 的记录中，按 hotelcd + Cd + Descript 汇总 RmNum。

    5. 酒店总间夜数：
       tjlb = '总计' 的记录中，按 hotelcd 汇总 RmNum。

    6. 客源占比：
       客源占比 = 客源间夜数 / 酒店总间夜数

    7. 输出说明：
       客源占比为小数形式：
       0.2536 表示 25.36%
****************************************************************************************/

DECLARE @HotelCd   VARCHAR(50) = 'B21002';       -- 酒店编码
DECLARE @StartDate DATE = '2026-05-01';          -- 查询开始日期，包含当天
DECLARE @EndDate   DATE = '2026-05-31';          -- 查询结束日期，包含当天

;WITH SourceData AS (
    /************************************************************************
    SourceData：
        汇总指定酒店、指定日期段内，各个客源的间夜数。

    过滤条件：
        tjlb = '客源'

    分组维度：
        hotelcd   酒店编码
        Cd        客源编码
        Descript  客源名称

    汇总指标：
        SourceRmNum = 每个客源在日期段内的 RmNum 合计
    ************************************************************************/
    SELECT
        hotelcd,
        Cd,
        Descript,
        SUM(ISNULL(RmNum, 0)) AS SourceRmNum
    FROM [ManageDB].[dbo].[crs_nazh]
    WHERE hotelcd = @HotelCd
      AND tjlb = '客源'
      AND rq >= @StartDate
      AND rq < DATEADD(DAY, 1, @EndDate)
    GROUP BY
        hotelcd,
        Cd,
        Descript
),
TotalData AS (
    /************************************************************************
    TotalData：
        汇总指定酒店、指定日期段内的酒店总间夜数。

    过滤条件：
        tjlb = '总计'

    汇总指标：
        TotalRmNum = 酒店在日期段内的总 RmNum 合计

    注意：
        这里的 TotalRmNum 作为客源占比的分母。
    ************************************************************************/
    SELECT
        hotelcd,
        SUM(ISNULL(RmNum, 0)) AS TotalRmNum
    FROM [ManageDB].[dbo].[crs_nazh]
    WHERE hotelcd = @HotelCd
      AND tjlb = '总计'
      AND rq >= @StartDate
      AND rq < DATEADD(DAY, 1, @EndDate)
    GROUP BY
        hotelcd
)
SELECT
    s.hotelcd AS 酒店编码,              -- 酒店编码
    s.Cd AS 客源编码,                   -- 客源编码
    s.Descript AS 客源名称,             -- 客源名称
    s.SourceRmNum AS 客源间夜数,        -- 当前客源在日期段内的间夜数合计
    t.TotalRmNum AS 酒店总间夜数,       -- 酒店在日期段内的总间夜数

    /************************************************************************
    客源占比：
        客源占比 = 客源间夜数 / 酒店总间夜数

    防止除零：
        如果 TotalRmNum 为 NULL 或 0，则返回 0。

    输出格式：
        DECIMAL(18,4)
        例如：
            0.2536 表示 25.36%
    ************************************************************************/
    CAST(
        CASE 
            WHEN ISNULL(t.TotalRmNum, 0) = 0 THEN 0
            ELSE s.SourceRmNum * 1.0 / t.TotalRmNum
        END AS DECIMAL(18, 4)
    ) AS 客源占比
FROM SourceData s
INNER JOIN TotalData t
    ON s.hotelcd = t.hotelcd             -- 按酒店编码关联客源汇总与总计汇总
ORDER BY
    s.SourceRmNum DESC;                  -- 按客源间夜数从高到低排序