CLASS lhc_ZI_TER_PROCESSORDERDETAILS DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_ter_processorderdetails RESULT result.

    METHODS UpdateCostingVariant FOR MODIFY
      IMPORTING keys FOR ACTION zi_ter_processorderdetails~UpdateCostingVariant RESULT result.

ENDCLASS.

CLASS lhc_ZI_TER_PROCESSORDERDETAILS IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD UpdateCostingVariant.

    MODIFY ENTITIES OF zi_ter_processorderdetails IN LOCAL MODE
        ENTITY zi_ter_processorderdetails
        UPDATE FIELDS ( klvari )
        WITH VALUE #( FOR ls_key IN keys ( %tky = ls_key-%tky
                                           klvari = ls_key-%param-klvari  ) ).
    "Read changed data for action result
    READ ENTITIES OF zi_ter_processorderdetails IN LOCAL MODE
      ENTITY zi_ter_processorderdetails
        ALL FIELDS WITH
        CORRESPONDING #( keys )
      RESULT DATA(lt_processorders).

    result = VALUE #( FOR ls_processorder IN lt_processorders ( %tky   = ls_processorder-%tky
                                                                %param = ls_processorder ) ).
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_TER_PROCESSORDERDETAILS DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_TER_PROCESSORDERDETAILS IMPLEMENTATION.

  METHOD save_modified.
    DATA lt_afko TYPE STANDARD TABLE OF afko.
    IF update-zi_ter_processorderdetails IS NOT INITIAL.
      DATA(lt_record) = update-zi_ter_processorderdetails.
      DELETE lt_record WHERE %control-klvari = if_abap_behv=>mk-off.
      SELECT * FROM afko
        FOR ALL ENTRIES IN @lt_record
        WHERE aufnr = @lt_record-aufnr
        INTO TABLE @lt_afko.
      IF sy-subrc IS INITIAL.

        LOOP AT lt_afko ASSIGNING FIELD-SYMBOL(<ls_afko>).
          <ls_afko>-klvari = VALUE #( update-zi_ter_processorderdetails[ aufnr = <ls_afko>-aufnr ]-klvari OPTIONAL ).
        ENDLOOP.
        UPDATE afko FROM TABLE lt_afko.
      ENDIF.

    ENDIF.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
