/*
INSERT INTO CustomerAnalysisOrders (AnalysisID, OrderID) VALUES (in_AnalysisID, in_OrderID);
INSERT IGNORE INTO CustomerAnalysisName ZAnalysisID, AnalysisName, LastChangeUser, LastChangeDate) VALUES (?, 'New List', 'retool', NOW());
*/

-- CALL ImportCustomerAnalysisOrdersCSV(AnalysisID , OrderID );

START TRANSACTION;

INSERT INTO CustomerAnalysisOrders (AnalysisID, OrderID)
VALUES {{ valuesString }};

INSERT IGNORE INTO CustomerAnalysisName 
(AnalysisID, AnalysisName, LastChangeUser, LastChangeDate)
VALUES ({{ newID }}, 'New List', 'retool', NOW());

COMMIT;