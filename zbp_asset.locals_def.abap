CLASS lcl_asset DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS setInitial FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Asset~setInitial.
    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR Asset~validateData.
    METHODS returnAsset FOR MODIFY
      IMPORTING keys FOR ACTION Asset~returnAsset RESULT result.
ENDCLASS.
