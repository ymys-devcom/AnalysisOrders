const columns = {{  getCAOrders.data }};
const rowCount = Object.keys(columns[Object.keys(columns)[0]]).length;

const data = Array.from({ length: rowCount }, (_, i) => {
  const row = {};
  for (const key in columns) {
    row[key] = columns[key][i];
  }
  return row;
});

const subTotalSum = data.reduce((sum, row) => sum + row.SubTotal, 0);

const discountSum = data.reduce((sum, row) => sum + row.Discount, 0);

const shippingSum = data.reduce((sum, row) => sum + row.SHCharge, 0);

const totalOrders = data.length;

const newCustomerOrders = data.filter(row => row.nu === 'Y');
const newCustomerCount = newCustomerOrders.length;
const newCustomerSubTotal = newCustomerOrders.reduce((sum, row) => sum + row.SubTotal, 0);

const marketingSpend = {{  table1.selectedRow.MarketingSpend ?? 0 }};

return {
  "TOTAL without shipping": subTotalSum,
  "TOTAL after discount": subTotalSum - discountSum,
  "Shipping": shippingSum,
  "Number of Orders Total": totalOrders,
  "AOV - average order value": totalOrders ? (subTotalSum / totalOrders) : "0.00",
  "TOTAL - New Customers": newCustomerSubTotal,
  "Number of New Customers": newCustomerCount,
  "CPA - Cost per acquisition": newCustomerCount ? (marketingSpend / newCustomerCount) : "0.00",
  "AOV - Average Order Value": newCustomerCount ? (newCustomerSubTotal / newCustomerCount) : "0.00"
};