@EndUserText.label: 'Employee Asset Management'
define root view entity ZI_EmployeeAsset
  as select from zasset_hdr
  composition [0..*] of ZI_AssetMovement as _Movements
{
  key id as AssignmentId,
      employee_ref as EmployeeRef,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZI_AssetCatalog', element: 'AssetTag' } }]
      asset_tag as AssetTag,
      status as Status,
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at as ChangedAt,
      _Movements
}
