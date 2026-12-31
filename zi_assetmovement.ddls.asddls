@EndUserText.label: 'Asset movement'
define view entity ZI_AssetMovement
  as select from zasset_move
  association to parent ZI_EmployeeAsset as _Assignment
    on $projection.AssignmentId = _Assignment.AssignmentId
{
  key movement_id as MovementId,
      assignment_id as AssignmentId,
      movement_type as MovementType,
      movement_date as MovementDate,
      _Assignment
}
