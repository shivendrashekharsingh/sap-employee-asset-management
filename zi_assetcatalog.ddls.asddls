@EndUserText.label: 'Asset catalogue value help'
define view entity ZI_AssetCatalog as select from zasset_cat {
  key asset_tag as AssetTag,
      description as Description
}
