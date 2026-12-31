# Asset assignment composition

The root represents an issued asset assignment. Its `_Movements` composition holds issue and return history. The child uses `_Assignment` as its parent association. The catalogue view supplies a value help for AssetTag.

Create the catalogue, header and movement tables in ADT, then activate the related CDS entities together. The behavior definition includes the child and the root association. Add synthetic catalogue entries in your test system before trying the value help.

The returnAsset action uses `ZCL_ASSET_RULES` to change an issued assignment to returned. The included ABAP Unit class covers the rule for issued and returned states. The action does not automatically create a history item. Add the movement creation to the same business transaction when implementing the full workflow.
