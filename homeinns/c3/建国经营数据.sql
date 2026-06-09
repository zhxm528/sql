--科目配置表
SELECT * FROM [Report].[dbo].TransCodeConfig WHERE hotelId='JL0001'

--C3经营日报数据
SELECT * 
FROM Report.dbo.Star_ttl
WHERE 
--bdate >= '2026-01-01' and bdate <= '2026-04-27'
bdate = '2026-05-07'
AND class='total'
AND hotelid ='JL0001'

--BI经营日报数据
SELECT hotelid,bdate,rms_ttl ,rms_occ ,rev_rm ,rev_ot ,rev_fb  
FROM Report.dbo.bi_ttl
WHERE 
--bdate >= '2026-05-01' and bdate <= '2026-05-16'
bdate = '2026-06-01'
AND class='total'
AND hotelid ='JL0001'

--BI经营房型数据
SELECT *  
FROM Report.dbo.bi_rmtype
WHERE 
--bdate >= '2026-05-01' and bdate <= '2026-05-16'
bdate = '2026-06-01'
AND hotelid ='JL0001'



--C3经营餐饮明细数据
SELECT * 
FROM Report.dbo.Star_htlrev
WHERE 
--bdate >= '2026-01-01' and bdate <= '2026-04-27'
bdate = '2026-05-16'
--AND dept ='ot'
AND hotelid ='JG0002'

--BI经营餐饮明细数据
SELECT * 
FROM Report.dbo.bi_htlrev
WHERE 
--bdate >= '2026-01-01' and bdate <= '2026-04-27'
bdate = '2026-05-20'
--AND dept ='ot'
AND hotelid ='JG0009'
ORDER BY bdate desc


--西苑、亮马模式 房型特殊处理
SELECT  * FROM Report.dbo.StarReportConfigSwitch  WHERE TypeCode='NotIncRommType'
--北展模式 房型特殊处理
SELECT  * FROM Report.dbo.StarReportConfigSwitch  WHERE  TypeCode='IncRommType'






