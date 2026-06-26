<App>
  <Include src="./functions.rsx" />
  <AppStyles id="$appStyles" css={include("./lib/$appStyles.css", "string")} />
  <Frame
    id="$main"
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    sticky={null}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Container
      id="group4"
      _direction="vertical"
      _flexWrap={true}
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      style={{ map: { background: "surfacePrimary" } }}
    >
      <View id="00030" viewKey="View 1">
        <Include src="./src/group1.rsx" />
        <Include src="./src/group2.rsx" />
      </View>
    </Container>
    <Include src="./src/container1.rsx" />
    <KeyValue
      id="keyValue1"
      data="{{ calcOrderStats.value }}"
      editIcon="bold/interface-edit-pencil"
      enableSaveActions={true}
      groupLayout="singleColumn"
      hidden="true"
      labelWrap={true}
      style={{}}
    />
  </Frame>
</App>
