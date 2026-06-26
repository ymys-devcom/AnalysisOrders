/*
UPDATE CustomerAnalysisName  SET AnalysisName=?, MarketingSpend=?, LastChangeUser=?, LastChangeDate=NOW() WHERE AnalysisID=?;
 */
-- CALL UpdateCustomerAnalysisNameById(in_AnalysisName,in_MarketingSpend,in_LastChangeUser,in_AnalysisID)
UPDATE
  CustomerAnalysisName
SET
  AnalysisName = '{{ table1.changesetArray?.[0]?.AnalysisName?.replace(/'/g, "''") ?? table1.data.find(row => row.AnalysisID === table1.changesetArray?.[0]?.AnalysisID)?.AnalysisName?.replace(/'/g, "''") }}',
  MarketingSpend = {{ table1.changesetArray?.[0]?.MarketingSpend ?? table1.data.find(row => row.AnalysisID === table1.changesetArray?.[0]?.AnalysisID)?.MarketingSpend }},
  LastChangeUser = '{{ current_user.fullName?.replace(/'/g, "''") }}',
  LastChangeDate = '{{ new Date() }}'
WHERE
  AnalysisID = {{ table1.changesetArray?.[0]?.AnalysisID }};