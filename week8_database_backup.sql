--  2
-- Full Backup
BACKUP DATABASE AdventureWorks2019
TO DISK = 'C:\Backups\AW_Full.bak'
WITH NAME = 'Full Backup Of AdventureWorks2019',
	COMPRESSION,
	STATS = 10;
GO

-- Differential 
BACKUP DATABASE AdventureWorks2019
TO DISK = 'C:\Backups\AW_Diff.bak'
WITH DIFFERENTIAL,
	NAME = 'Differential Backup Of AdventureWorks2019',
	COMPRESSION,
	STATS = 10;
GO

-- Transaction Logs 
BACKUP LOG AdventureWorks2019
TO DISK = 'C:\Backups\AW_Log.bak'
WITH NAME = 'Log Backup Of AdventureWorks2019',
	COMPRESSION,
	STATS = 10;
GO

-- Restore Full Backup
RESTORE DATABASE AdventureWorks2019
FROM DISK = 'C:\Backups\AW_Full.bak'
WITH NORECOVERY; 
GO

-- Restore Differential
RESTORE DATABASE AdventureWorks2019
FROM DISK = 'C:\Backups\AW_Diff.bak'
WITH NORECOVERY;
GO

-- Restore Transaction Logs 
RESTORE LOG AdventureWorks2019
FROM DISK = 'C:\Backups\AW_Log.bak'
WITH RECOVERY; 
GO

----------------------- 3 ---------------------------------
ALTER DATABASE AdventureWorks2019
SET RECOVERY FULL;
GO

-- 5 
DELETE FROM Sales.SalesOrderDetail;
GO

SELECT COUNT(*)  FROM Sales.SalesOrderDetail;
GO


-- 6
BACKUP LOG AdventureWorks2019
TO DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\AdventureWorks2019TransactionLog.ldf'
WITH NAME = 'AdventureWorks2019 Transaction Log Backup',
	COMPRESSION,
	STATS = 10;
GO

