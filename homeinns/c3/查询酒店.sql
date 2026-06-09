SELECT 
    so.hotelCode,
    so.hotelName,
    so.PropertyType,
    CASE 
        WHEN so.PropertyType = 'SLZY' THEN '首旅置业'
        WHEN so.PropertyType = 'FCQD' THEN '非产权店'
        WHEN so.PropertyType = 'SJJT' THEN '首酒集团'
        WHEN so.PropertyType = 'BJ'   THEN '北展'
        WHEN so.PropertyType = 'SFT'  THEN '首副投'
        WHEN so.PropertyType = 'SLJT' THEN '首旅集团'
        ELSE so.PropertyType
    END AS PropertyTypeName,
    so.GroupCode,
    CASE 
        WHEN so.GroupCode = 'JG' THEN N'建国'
        WHEN so.GroupCode = 'JL' THEN N'京伦'
        WHEN so.GroupCode = 'NY' THEN N'南苑'
        WHEN so.GroupCode = 'NH' THEN N'云荟'
        WHEN so.GroupCode = 'NI' THEN N'诺金'
        WHEN so.GroupCode = 'KP' THEN N'凯宾'
        WHEN so.GroupCode = 'NU' THEN N'诺岚'
        ELSE so.GroupCode
    END AS GroupCodeName
FROM [CrsStar].dbo.StarHotelBaseInfo so
WHERE so.GroupCode IN ('JG','JL','NY','NH','NI','KP','NU')
  AND so.Status = 1
  AND so.IsDelete = 0;

-- 查询C3酒店
SELECT hotelCode,hotelName,so.PropertyType,so.GroupCode  FROM [CrsStar].dbo.StarHotelBaseInfo so
WHERE so.GroupCode IN ('JG','JL','NY','NH','NI','KP','NU')
and so.Status =1 and so.IsDelete =0
SELECT *  FROM [CrsStar].dbo.StarHotelBaseInfo so
WHERE so.hotelCode IN ('UC0001','UC0003')

SELECT *  FROM [CrsStar].dbo.StarHotelBaseInfo so
WHERE so.hotelCode IN ('NY0001','NY0002','NY0003','NY0011','NY0016','NY0007','NY0006','NY0008','NY0009','NY0013','NY0015','NY0020','NY0017','NY0021','NY0012','NY0022','NY0023','NY0025','NY0024')
and so.Status =1 and so.IsDelete =0



SELECT ID,GroupCode,HotelCode,HotelName,Sort,so.PMSType,so.PropertyType  FROM [CrsStar ].dbo.StarHotelBaseInfo so 
WHERE so.GroupCode IN('JG','JL','NY','NH','NI','KP','NU')
and so.status = 1 and so.IsDelete = 0
-- and so.PropertyType NOT IN('SLZY','SJJT','BZ','SLJT')
-- (so.HotelName like '%澄碧%' OR so.HotelCode IN ('JG0067','JG0031'))
ORDER BY so.PropertyType desc