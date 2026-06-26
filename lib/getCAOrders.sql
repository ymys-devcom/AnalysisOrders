SELECT a.OrderID, IF(o.BrandCode=1,'AV',IF(o.BrandCode=2,'AGD','PYR')) AS BrandCode,
  os.Status, LEFT(o.Zip, 5) AS ZipCode, o.OrderCmpltDt,  og.SHCharge, og.SubTotal, 
  oc.CouponID, o.CardType, IFNULL(oc.Discount, 0) AS Discount,
  IF(TIMESTAMPDIFF(DAY, o.OrderCrtDt, c.CreateDt) > -7,'Y','') AS nu
FROM
  CustomerAnalysisOrders a
  LEFT JOIN Orders o ON a.OrderID = o.OrderID
  LEFT JOIN OrderStatus os ON o.OrderID = os.OrderID
  LEFT JOIN OrderShipping og ON o.OrderID = og.OrderID
  LEFT JOIN OrderCoupons oc ON o.OrderID = oc.OrderID
  LEFT JOIN Customers c ON o.CustomerID = c.CustomerID

WHERE
  a.AnalysisID = COALESCE(
    {{ table1.selectedRow?.AnalysisID || null }},
    (
      SELECT
        MAX(AnalysisID)
      FROM
        CustomerAnalysisName
    )
  )