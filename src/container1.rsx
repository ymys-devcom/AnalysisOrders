<Container
  id="container1"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  loading="{{ importWithRollback.isFetching }}"
  margin="8px 0px"
  padding="12px"
  showBody={true}
  showHeader={true}
  style={{ ordered: [{ border: "rgba(234, 234, 234, 1)" }] }}
>
  <Header>
    <Text
      id="containerTitle1"
      value="#### Customer Analysis Orders"
      verticalAlign="center"
    />
  </Header>
  <View id="a926b" viewKey="View 1">
    <Button id="searchButton" text="Search">
      <Event
        id="5f36b189"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              options: { ordered: [{ newTab: false }, { forceReload: true }] },
            },
            {
              url: "https://admin-uat.pyrworkshop.com/\napps/88bb6bb4-13b4-11f0-8859-8be8ca7ff2de/reports/AnalysisOrders/?q={{ searchMe.value }}",
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Form
      id="form1"
      disableSubmit="{{ !fileDropzone.value?.length }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      padding="12px"
      requireValidation={true}
      resetAfterSubmit={true}
      showBody={true}
      showFooter={true}
      showHeader={true}
    >
      <Header>
        <Text
          id="formTitle1"
          value="##### Create New Analysis
Upload a CSV file with order IDs"
          verticalAlign="center"
        />
      </Header>
      <Body>
        <FileDropzone
          id="fileDropzone"
          _isUpgraded={true}
          appendNewSelection={true}
          iconBefore="bold/interface-upload-button-2"
          label=""
          labelPosition="top"
          maxCount={20}
          maxSize="250mb"
          placeholder="Drop your CSV file here or browse"
        />
      </Body>
      <Footer>
        <Button
          id="createAnalysisButton"
          iconAfter="bold/programming-application-add"
          style={{ ordered: [{ borderRadius: "borderRadius" }] }}
          submit={true}
          submitTargetId="form1"
          text="Create Analysis"
        />
      </Footer>
      <Event
        id="77e1f372"
        event="submit"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="importWithRollback"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Form>
    <TextInput
      id="searchMe"
      hideLabel={true}
      iconBefore="bold/interface-search"
      label="Search"
      placeholder="Enter report name"
      value="{{ urlparams.q }}"
    />
    <Table
      id="table1"
      actionsOverflowPosition={1}
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ getCANames.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      disableSave=""
      emptyMessage="No rows found"
      enableSaveActions={true}
      primaryKeyColumnId="0d587"
      rowHeight="small"
      searchTerm="{{ searchMe.value }}"
      showBorder={true}
      showColumnBorders={true}
      showFooter={true}
      showHeader={true}
    >
      <Column
        id="0d587"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="AnalysisID"
        label="id"
        placeholder="Enter value"
        position="center"
        size={36.296875}
      />
      <Column
        id="7e8b9"
        alignment="left"
        backgroundColor="{{ currentSourceRow.AnalysisID === tempState.value ? '#FDE68A' : 'transparent' }}
"
        editable="{{ currentSourceRow.AnalysisID === tempState.value }}"
        format="string"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="AnalysisName"
        label="Report Name"
        placeholder="Enter value"
        position="center"
        size={460.96875}
      >
        <Event
          id="0f6c4f95"
          event="clickCell"
          method="openUrl"
          params={{
            ordered: [
              { url: "?id={{ currentRow.AnalysisID }}" },
              { options: { ordered: [{ newTab: false }] } },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="dbcd0"
        alignment="right"
        backgroundColor="{{ currentSourceRow.AnalysisID === tempState.value ? '#FDE68A' : 'transparent' }}"
        editable="{{ currentSourceRow.AnalysisID === tempState.value }}"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="MarketingSpend"
        label="Marketing Spend"
        position="center"
        size={145}
      />
      <Column
        id="df87f"
        alignment="left"
        editable="false"
        format="string"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="LastChangeUser"
        label="user"
        placeholder="Enter value"
        position="center"
        size={103.5625}
      />
      <Column
        id="a039a"
        alignment="left"
        editable="false"
        format="date"
        groupAggregationMode="none"
        key="LastChangeDate"
        label="date"
        placeholder="Enter value"
        position="center"
        size={92.59375}
      />
      <Action
        id="1827f"
        icon={
          '{{ tempState.value === currentSourceRow?.AnalysisID ? "/icon:line/interface-delete-circle" : "/icon:line/interface-edit-write-1"  }}'
        }
        label="{{ tempState.value === currentSourceRow?.AnalysisID ? 'Exit Edit Mode' : 'Edit' }}"
      >
        <Event
          id="ea81b519"
          enabled="{{ tempState.value !== currentSourceRow?.AnalysisID }}"
          event="clickAction"
          method="run"
          params={{
            ordered: [
              {
                src: "tempState.setValue(currentRow?.AnalysisID)\n\ntable1.clearChangeset()",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="15953b75"
          enabled="{{ tempState.value === currentSourceRow?.AnalysisID }}"
          event="clickAction"
          method="run"
          params={{
            ordered: [{ src: "tempState.setValue()\ntable1.clearChangeset()" }],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Action>
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="d7935"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="70073538"
          event="clickToolbar"
          method="refresh"
          pluginId="table1"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <Event
        id="f8654ab1"
        enabled=""
        event="save"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="updateCAOrders"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Table>
    <Container
      id="container3"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      padding="0"
      showBody={true}
      showHeader={true}
    >
      <Header>
        <Text
          id="containerTitle3"
          value="##### Orders for {{ table1.selectedSourceRow?.AnalysisName || getAnalysisNameByID.data.AnalysisName[0] }}"
          verticalAlign="center"
        />
      </Header>
      <View id="3c3d9" viewKey="View 1">
        <Table
          id="table2"
          autoColumnWidth={true}
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ getCAOrders.data }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          emptyMessage="No rows found"
          enableSaveActions={true}
          rowHeight="small"
          showFooter={true}
          showHeader={true}
          toolbarPosition="bottom"
        >
          <Column
            id="04ca2"
            alignment="center"
            editable="false"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="OrderID"
            label="OrderID"
            placeholder="Enter value"
            position="center"
            size={78.59375}
            summaryAggregationMode="none"
          />
          <Column
            id="f985b"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="BrandCode"
            label="Brand code"
            placeholder="Enter value"
            position="center"
            size={86.609375}
            summaryAggregationMode="none"
          />
          <Column
            id="27c7e"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="nu"
            label="New"
            placeholder="Enter value"
            position="center"
            size={43.75}
            summaryAggregationMode="none"
          />
          <Column
            id="b5c50"
            alignment="center"
            format="string"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="Status"
            label="Status"
            placeholder="Enter value"
            position="center"
            size={71.953125}
            summaryAggregationMode="none"
            valueOverride="{{ _.startCase(item) }}"
          />
          <Column
            id="46e3d"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="ZipCode"
            label="Zip code"
            placeholder="Enter value"
            position="center"
            size={68.546875}
            summaryAggregationMode="none"
          />
          <Column
            id="7d675"
            alignment="left"
            format="date"
            groupAggregationMode="none"
            key="OrderCmpltDt"
            label="OrderCmpltDt"
            placeholder="Enter value"
            position="center"
            size={103.96875}
            summaryAggregationMode="none"
          />
          <Column
            id="ccbd6"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="SHCharge"
            label="Shipping"
            placeholder="Enter value"
            position="center"
            size={71.171875}
            summaryAggregationMode="none"
          />
          <Column
            id="64b14"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="SubTotal"
            label="Sub Total"
            placeholder="Enter value"
            position="center"
            size={72.484375}
            summaryAggregationMode="none"
          />
          <Column
            id="44913"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="Discount"
            label="Discount"
            placeholder="Enter value"
            position="center"
            size={70.90625}
            summaryAggregationMode="none"
          />
          <Column
            id="5e4e2"
            alignment="center"
            format="string"
            groupAggregationMode="none"
            key="CouponID"
            label="Coupon"
            placeholder="Enter value"
            position="center"
            size={78.21875}
            summaryAggregationMode="none"
          />
          <Column
            id="77c20"
            alignment="center"
            format="string"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="CardType"
            label="Card type"
            placeholder="Enter value"
            position="center"
            size={75.046875}
            summaryAggregationMode="none"
            valueOverride="{{ _.startCase(item) }}"
          />
          <ToolbarButton
            id="1a"
            icon="bold/interface-text-formatting-filter-2"
            label="Filter"
            type="filter"
          />
          <ToolbarButton
            id="3c"
            icon="bold/interface-download-button-2"
            label="Download"
            type="custom"
          >
            <Event
              id="1400ee2c"
              event="clickToolbar"
              method="exportData"
              pluginId="table2"
              type="widget"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
          <ToolbarButton
            id="4d"
            icon="bold/interface-arrows-round-left"
            label="Refresh"
            type="custom"
          >
            <Event
              id="4a7c3984"
              event="clickToolbar"
              method="refresh"
              pluginId="table2"
              type="widget"
              waitMs="0"
              waitType="debounce"
            />
          </ToolbarButton>
        </Table>
      </View>
    </Container>
  </View>
</Container>
