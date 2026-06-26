return {{ (() => {
  const file = fileDropzone.value[0];
  if (!file || !file.base64Data) {
    return;
  }
  
  const csvRaw = atob(file.base64Data);
  
  const lines = csvRaw.trim().split('\n');
  
  const orderIDs = lines
    .map(line => line.trim())
    .filter(line => line !== '' && line !== 'OrderID');
  
  return orderIDs;
})() }}