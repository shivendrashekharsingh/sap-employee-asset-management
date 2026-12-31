CLASS ltc_asset_rules DEFINITION FINAL FOR TESTING DURATION SHORT RISK LEVEL HARMLESS.
  PRIVATE SECTION.
    METHODS issued_can_return FOR TESTING.
    METHODS returned_cannot_return FOR TESTING.
ENDCLASS.
CLASS ltc_asset_rules IMPLEMENTATION.
  METHOD issued_can_return.
    cl_abap_unit_assert=>assert_true( act = zcl_asset_rules=>can_return( 'I' ) ).
  ENDMETHOD.
  METHOD returned_cannot_return.
    cl_abap_unit_assert=>assert_false( act = zcl_asset_rules=>can_return( 'R' ) ).
  ENDMETHOD.
ENDCLASS.
