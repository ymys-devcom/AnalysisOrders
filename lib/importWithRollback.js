const { nuAnalysisID } = await getNewAnalysisID.trigger();
const newID = nuAnalysisID[0] + 1;

const orderIDs = t_parseCSV.value ?? [];

const valuesString = orderIDs
  .map((orderID) => `(${newID}, '${orderID}')`)
  .join(", ");

await importCAOrdersCSV.trigger({
  additionalScope: {
    valuesString,
    newID,
  },
});
