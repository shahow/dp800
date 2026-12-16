-- This file contains SQL statements that will be executed after the build script.
--DELETE FROM dbo.test WHERE id in (-1, -2); -- Replace with your actual table name and condition;
-- INSERT INTO dbo.test (Id, Description) VALUES (-1, 'Sample description 1');
--INSERT INTO dbo.test (Id, Description) VALUES (-2, 'Sample description 2');

MERGE INTO dbo.test AS target
USING (VALUES (-1, 'Updated description 1'), (-2, 'Updated description 2')) AS source (Id, Description)
ON target.Id = source.Id
WHEN MATCHED THEN
    UPDATE SET target.Description = source.Description
WHEN NOT MATCHED THEN
    INSERT (Id, Description) VALUES (source.Id, source.Description);