<GlobalFunctions>
  <Folder id="retoolers">
    <SqlQueryUnified
      id="getAnalysisNameByID"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/getAnalysisNameByID.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      resourceTypeOverride=""
      showSuccessToaster={false}
      showUpdateSetValueDynamicallyToggle={false}
      updateSetValueDynamically={true}
      warningCodes={[]}
    />
    <Function
      id="calcOrderStats"
      funcBody={include("./lib/calcOrderStats.js", "string")}
      runBehavior="debounced"
    />
    <Function
      id="t_parseCSV"
      funcBody={include("./lib/t_parseCSV.js", "string")}
      runBehavior="debounced"
    />
    <State id="tempState" />
    <JavascriptQuery
      id="importWithRollback"
      isMultiplayerEdited={false}
      notificationDuration={4.5}
      query={include("./lib/importWithRollback.js", "string")}
      resourceName="JavascriptQuery"
      showFailureToaster={false}
      successMessage="Analysis Created Successfully!"
    >
      <Event
        id="8cd08c1a"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="getCANames"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="bd9f9073"
        event="failure"
        method="run"
        params={{
          ordered: [{ src: "console.warn(`❌ Failed on ${orders[i]}`" }],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </JavascriptQuery>
  </Folder>
  <SqlQueryUnified
    id="getCANames"
    isMultiplayerEdited={false}
    query={include("./lib/getCANames.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    runWhenPageLoads={true}
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="dc75b824"
      event="success"
      method="selectRow"
      params={{
        ordered: [
          {
            options: {
              ordered: [
                { mode: "index" },
                { indexType: "display" },
                { index: "0" },
                { key: null },
              ],
            },
          },
        ],
      }}
      pluginId="table1"
      type="widget"
      waitMs="300"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="getCAOrders"
    isMultiplayerEdited={false}
    query={include("./lib/getCAOrders.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    showFailureToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="importCAOrdersCSV"
    enableTransformer={true}
    isMultiplayerEdited={false}
    query={include("./lib/importCAOrdersCSV.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="updateCAOrders"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/updateCAOrders.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showUpdateSetValueDynamicallyToggle={false}
    successMessage="Analysis Updated Successfully!"
    updateSetValueDynamically={true}
    warningCodes={[]}
  >
    <Event
      id="c94980eb"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="getCANames"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
    <Event
      id="faafd807"
      event="success"
      method="setValue"
      params={{
        ordered: [{ value: "{{ tempState.value -tempState.value }}" }],
      }}
      pluginId="tempState"
      type="state"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="getNewAnalysisID"
    query={include("./lib/getNewAnalysisID.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    warningCodes={[]}
  />
</GlobalFunctions>
