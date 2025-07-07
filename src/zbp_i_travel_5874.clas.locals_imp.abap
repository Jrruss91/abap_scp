CLASS lhc_Travel DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Travel RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Travel RESULT result.

    METHODS acceptTravel FOR MODIFY
      IMPORTING keys FOR ACTION Travel~acceptTravel RESULT result.

    METHODS createTravelByTemplate FOR MODIFY
      IMPORTING keys FOR ACTION Travel~createTravelByTemplate RESULT result.

    METHODS rejectTravel FOR MODIFY
      IMPORTING keys FOR ACTION Travel~rejectTravel RESULT result.

    METHODS validateCustomer FOR VALIDATE ON SAVE
      IMPORTING keys FOR Travel~validateCustomer.

    METHODS validateDates FOR VALIDATE ON SAVE
      IMPORTING keys FOR Travel~validateDates.

    METHODS validateStatus FOR VALIDATE ON SAVE
      IMPORTING keys FOR Travel~validateStatus.

ENDCLASS.

CLASS lhc_Travel IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD acceptTravel.

* Modify in local mode - BO - related updates there are not relevant for autorization objects
    MODIFY ENTITIES OF z_i_travel_5874 IN LOCAL MODE
           ENTITY Travel
           UPDATE FIELDS ( OverallStatus )
           WITH VALUE #( FOR key_row IN keys ( Travelid = key_row-Travelid
                         OverallStatus = 'A' ) ) "Accepted
           FAILED failed
           REPORTED reported.


    READ ENTITIES OF z_i_travel_5874 IN LOCAL MODE
          ENTITY Travel
          FIELDS ( AgencyId
                   CustomerId
                   BeginDate
                   EndDate
                   BookingFee
                   TotalPrice
                   CurrencyCode
                   OverallStatus
                   Description
                   CreatedBy
                   CreatedAt
                   LastChangedBy
                   LastChangedAt )
          WITH VALUE #( FOR key_row1 IN keys ( Travelid = key_row1-Travelid ) )
          RESULT DATA(lt_travel).


    result = VALUE #( FOR ls_travel IN lt_travel ( Travelid = ls_travel-Travelid
                                                   %param   = ls_travel ) ).

  ENDMETHOD.

  METHOD createTravelByTemplate.

* keys[ 1 ]-Travelid
* result[ 1 ]-
* mapped-
* failed-
* reported-

*       READ ENTITY z_i_travel_5874
*              FIELDS ( Travelid AgencyId CustomerId BookingFee TotalPrice CurrencyCode )
*              WITH VALUE #( FOR row_key IN keys ( %key = row_key-%key ) )
*              RESULT lt_read_entity_travel
*              FAILED failed
*              REPORTED reported.

*    CHECK failed IS INITIAL.

    READ ENTITIES OF z_i_travel_5874
              ENTITY Travel
              FIELDS ( Travelid AgencyId CustomerId BookingFee TotalPrice CurrencyCode )
              WITH VALUE #( FOR row_key IN keys ( %key = row_key-%key ) )
              RESULT DATA(lt_entity_travel)
              FAILED failed
              REPORTED reported.


    DATA: lt_create_travel TYPE TABLE FOR CREATE z_i_travel_5874\\Travel.

    SELECT MAX( travel_id ) FROM ztb_travel_5874
          INTO @DATA(lv_travel_id).

    DATA(lv_today) = cl_abap_context_info=>get_system_date( ).

    lt_create_travel = VALUE #( FOR create_row IN lt_entity_travel INDEX INTO idx
                                ( Travelid    = lv_travel_id + idx
                                AgencyId      = create_row-AgencyId
                                CustomerId    = create_row-CustomerId
                                BeginDate     = lv_today
                                EndDate       = lv_today + 30
                                BookingFee    = create_row-BookingFee
                                TotalPrice    = create_row-TotalPrice
                                CurrencyCode  = create_row-CurrencyCode
                                Description   = 'Add comments'
                                OverallStatus = 'O' ) ).

    MODIFY ENTITIES OF z_i_travel_5874
           IN LOCAL MODE ENTITY travel
           CREATE FIELDS ( Travelid
                           AgencyId
                           CustomerId
                           BeginDate
                           EndDate
                           BookingFee
                           TotalPrice
                           CurrencyCode
                           Description
                           OverallStatus )
     WITH lt_create_travel
      MAPPED mapped
      FAILED failed
      REPORTED reported.

    result = VALUE #( FOR result_row IN lt_create_travel INDEX INTO idx
                      ( %cid_ref = keys[ idx ]-%cid_ref
                        %key     = keys[ idx ]-%key
                        %param   = CORRESPONDING #( result_row ) ) ).

  ENDMETHOD.

  METHOD rejectTravel.
* Modify in local mode - bo - related updates there are not relevant for autorization objects
    MODIFY ENTITIES OF z_i_travel_5874 IN LOCAL MODE
           ENTITY Travel
           UPDATE FIELDS ( OverallStatus )
           WITH VALUE #( FOR key_row IN keys ( Travelid = key_row-Travelid
                         OverallStatus = 'X' ) ) "Rejected
           FAILED failed
           REPORTED reported.


    READ ENTITIES OF z_i_travel_5874 IN LOCAL MODE
          ENTITY Travel
          FIELDS ( AgencyId
                   CustomerId
                   BeginDate
                   EndDate
                   BookingFee
                   TotalPrice
                   CurrencyCode
                   OverallStatus
                   Description
                   CreatedBy
                   CreatedAt
                   LastChangedBy
                   LastChangedAt )
          WITH VALUE #( FOR key_row1 IN keys ( Travelid = key_row1-Travelid ) )
          RESULT DATA(lt_travel).


    result = VALUE #( FOR ls_travel IN lt_travel ( Travelid = ls_travel-Travelid
                                                   %param   = ls_travel ) ).
  ENDMETHOD.

  METHOD validateCustomer.
  ENDMETHOD.

  METHOD validateDates.
  ENDMETHOD.

  METHOD validateStatus.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_Z_I_TRAVEL_5874 DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_Z_I_TRAVEL_5874 IMPLEMENTATION.

  METHOD save_modified.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
