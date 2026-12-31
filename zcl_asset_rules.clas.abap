CLASS zcl_asset_rules DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS can_return
      IMPORTING status TYPE c
      RETURNING VALUE(result) TYPE abap_bool.
ENDCLASS.
CLASS zcl_asset_rules IMPLEMENTATION.
  METHOD can_return.
    result = xsdbool( status = 'I' ).
  ENDMETHOD.
ENDCLASS.
