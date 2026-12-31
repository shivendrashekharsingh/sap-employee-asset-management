CLASS lcl_asset IMPLEMENTATION.
  METHOD setInitial.
    MODIFY ENTITIES OF ZI_EmployeeAsset IN LOCAL MODE
      ENTITY Asset UPDATE FIELDS ( Status )
      WITH VALUE #( FOR key IN keys ( %tky = key-%tky Status = 'I' ) ).
  ENDMETHOD.
  METHOD validateData.
    READ ENTITIES OF ZI_EmployeeAsset IN LOCAL MODE
      ENTITY Asset ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      IF row-EmployeeRef IS INITIAL OR row-AssetTag IS INITIAL.
        APPEND VALUE #( %tky = row-%tky ) TO failed-Asset.
        APPEND VALUE #( %tky = row-%tky
          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                        text = 'Employee reference and asset tag are required' ) ) TO reported-Asset.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD returnAsset.
    READ ENTITIES OF ZI_EmployeeAsset IN LOCAL MODE
      ENTITY Asset ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(rows).
    LOOP AT rows INTO DATA(row).
      DATA lv_status TYPE c LENGTH 1.
      IF zcl_asset_rules=>can_return( row-Status ) = abap_true.
        lv_status = 'R'.
      ELSE.
        lv_status = row-Status.
      ENDIF.
      MODIFY ENTITIES OF ZI_EmployeeAsset IN LOCAL MODE
        ENTITY Asset UPDATE FIELDS ( Status )
        WITH VALUE #( ( %tky = row-%tky Status = lv_status ) ).
    ENDLOOP.
    READ ENTITIES OF ZI_EmployeeAsset IN LOCAL MODE
      ENTITY Asset ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(updated).
    result = VALUE #( FOR item IN updated ( %tky = item-%tky %param = item ) ).
  ENDMETHOD.
ENDCLASS.
