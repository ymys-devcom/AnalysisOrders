<Container
  id="group1"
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
    <Text
      id="text1"
      value="##### New Customer Statistic"
      verticalAlign="center"
    />
  </Header>
  <View id="00030" viewKey="View 1">
    <Statistic
      id="statistic1"
      currency=" USD"
      decimalPlaces=""
      enableTrend={true}
      formattingStyle="currency"
      label="TOTAL (New Customers)"
      labelCaption={
        '{{ !isNaN(calcOrderStats.value["Number of New Customers"] / calcOrderStats.value["Number of Orders Total"]) ? (calcOrderStats.value["Number of New Customers"] / calcOrderStats.value["Number of Orders Total"] * 100).toFixed(2) + \'%\' : \'\' }}'
      }
      positiveTrend="{{ self.value >= 0 }}"
      secondaryCurrency="USD"
      secondaryDecimalPlaces="2"
      secondaryEnableTrend={true}
      secondaryFormattingStyle="percent"
      secondaryPadDecimal={true}
      secondaryPositiveTrend="{{ self.secondaryValue >= 0 }}"
      secondaryShowSeparators={true}
      secondarySignDisplay="trendArrows"
      secondaryValue=""
      showSeparators={true}
      style={{ ordered: [{ valueFontSize: "18px" }, { fontSize: "12px" }] }}
      value={'{{ calcOrderStats.value["TOTAL - New Customers"] }}'}
    />
    <Statistic
      id="statistic6"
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
      value={'{{ calcOrderStats.value["AOV - Average Order Value"] }}'}
    />
    <Statistic
      id="statistic3"
      currency=" USD"
      enableTrend={true}
      label="# of New Customers"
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
      value={'{{ calcOrderStats.value["Number of New Customers"] }}'}
    />
    <Statistic
      id="statistic4"
      currency=" USD"
      enableTrend={true}
      formattingStyle="currency"
      label="CPA (Cost Per Acquisition)"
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
      value={'{{ calcOrderStats.value["CPA - Cost per acquisition"] }}'}
    />
  </View>
</Container>
