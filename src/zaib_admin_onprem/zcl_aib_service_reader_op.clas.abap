"! Like the superclass, but with the XCO library of Standard ABAP. It also sees service definitions and views
"! in the software component HOME and those of SAP. ZCL_AIB_SERVICE_READER uses this class if it exists.
CLASS zcl_aib_service_reader_op DEFINITION PUBLIC INHERITING FROM zcl_aib_service_reader FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS service_definition REDEFINITION.
    METHODS entity REDEFINITION.
    METHODS view REDEFINITION.
    METHODS view_entity REDEFINITION.
    METHODS custom_entity REDEFINITION.
    METHODS entity_names REDEFINITION.
    METHODS local_source REDEFINITION.
    METHODS annotations REDEFINITION.
ENDCLASS.
CLASS zcl_aib_service_reader_op IMPLEMENTATION.
  METHOD service_definition.
    result = xco_abap_repository=>object->srvd->for( CONV #( name ) ).
  ENDMETHOD.

  METHOD entity.
    result = xco_cds=>entity( CONV #( name ) ).
  ENDMETHOD.

  METHOD view.
    result = xco_cds=>view( CONV #( name ) ).
  ENDMETHOD.

  METHOD view_entity.
    result = xco_cds=>view_entity( CONV #( name ) ).
  ENDMETHOD.

  METHOD custom_entity.
    result = xco_cds=>custom_entity( CONV #( name ) ).
  ENDMETHOD.

  METHOD entity_names.
    DATA types TYPE RANGE OF ddddlsrc-source_type.
    " Q custom entity, W view entity, P projection view, V or initial view with a DDIC view
    types = COND #( WHEN custom_entities = abap_true
                    THEN VALUE #( ( sign = 'I' option = 'EQ' low = 'Q' ) )
                    ELSE VALUE #( sign = 'I' option = 'EQ' ( low = 'W' ) ( low = 'P' ) ( low = 'V' ) ( low = ' ' ) ) ).
    SELECT FROM ddddlsrc AS s
      LEFT OUTER JOIN ddddlsrct AS t ON t~ddlname = s~ddlname AND t~as4local = s~as4local AND t~ddlanguage = @sy-langu
      FIELDS s~ddlname AS name, t~ddtext AS description
      WHERE s~as4local = 'A' AND s~source_type IN @types AND s~ddlname IN @names
      ORDER BY s~ddlname
      INTO CORRESPONDING FIELDS OF TABLE @result
      UP TO @max_rows ROWS.
  ENDMETHOD.

  METHOD local_source.
    DATA code TYPE string_table.
    DATA(name) = CONV seoclsname( to_upper( class_name ) ).
    " Definitions may be in either of the two includes
    LOOP AT VALUE string_table( ( CONV #( cl_oo_classname_service=>get_ccdef_name( name ) ) )
                                ( CONV #( cl_oo_classname_service=>get_ccimp_name( name ) ) ) ) INTO DATA(include).
      DATA(program) = CONV progname( include ).
      READ REPORT program INTO code.
      IF sy-subrc = 0.
        result = |{ result }{ concat_lines_of( table = code sep = |\n| ) }\n|.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD annotations.
    result = xco_cds=>annotations->aggregated->of( target ).
  ENDMETHOD.
ENDCLASS.
