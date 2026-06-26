<Container
  id="group2"
  _flexWrap={true}
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  padding="12px"
  showBody={true}
  showBorder={false}
  showHeader={true}
  style={{ map: { background: "surfacePrimary" } }}
>
  <Header>
    <Text id="text2" value="##### General Statistic" verticalAlign="center" />
  </Header>
  <View id="00030" viewKey="View 1">
    <Statistic
      id="statistic7"
      currency=" USD"
      enableTrend={true}
      formattingStyle="currency"
      label="TOTAL Without Shipping"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["TOTAL without shipping"] }}'}
    />
    <Statistic
      id="statistic10"
      currency=" USD"
      enableTrend={true}
      formattingStyle="currency"
      label="Shipping"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["Shipping"] }}'}
    />
    <Statistic
      id="statistic9"
      currency=" USD"
      enableTrend={true}
      label="# of Orders Total"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["Number of Orders Total"] }}'}
    />
    <Statistic
      id="statistic11"
      currency=" USD"
      enableTrend={true}
      formattingStyle="currency"
      label="AOV (Average Order Value)"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["AOV - average order value"] }}'}
    />
    <Statistic
      id="statistic8"
      currency=" USD"
      enableTrend={true}
      formattingStyle="currency"
      label="TOTAL After Discount"
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["TOTAL after discount"] }}'}
    />
  </View>
</Container>
