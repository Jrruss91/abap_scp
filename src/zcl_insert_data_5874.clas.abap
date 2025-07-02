CLASS zcl_insert_data_5874 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES: if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_insert_data_5874 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: lt_travel   TYPE TABLE OF ztb_travel_5874,
          lt_booking  TYPE TABLE OF ztb_booking_5874,
          lt_book_sup TYPE TABLE OF zbooksuppl_5874.

    SELECT travel_id,
           agency_id,
           customer_id,
           begin_date,
           end_date,
           booking_fee,
           total_price,
           currency_code,
           description,
           status AS overall_status,
           createdby AS created_by,
           createdat AS created_at,
           lastchangedby AS last_changed_by,
           lastchangedat AS last_changed_at
     FROM /dmo/travel
      INTO CORRESPONDING FIELDS OF TABLE @lt_travel
      UP TO 50 ROWS.

    IF sy-subrc EQ 0.

      SELECT * FROM /dmo/booking
        FOR ALL ENTRIES IN @lt_travel
        WHERE travel_id EQ @lt_travel-travel_id
        INTO CORRESPONDING FIELDS OF TABLE @lt_booking.

      SELECT * FROM /dmo/book_suppl
        FOR ALL ENTRIES IN @lt_booking
        WHERE travel_id EQ @lt_booking-travel_id
          AND booking_id EQ @lt_booking-booking_id
         INTO CORRESPONDING FIELDS OF TABLE @lt_book_sup.

      DELETE FROM: ztb_travel_5874,
                   ztb_booking_5874,
                   zbooksuppl_5874.

      INSERT: ztb_travel_5874 FROM TABLE @lt_travel,
              ztb_booking_5874 FROM TABLE @lt_booking,
              zbooksuppl_5874 FROM TABLE @lt_book_sup.

      out->write( 'DONE!' ).

    ELSE.

      out->write( 'No se encontraron registros!' ).
    ENDIF.


  ENDMETHOD.

ENDCLASS.
