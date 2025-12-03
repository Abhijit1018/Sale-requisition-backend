CLASS zcl_database_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_DATABASE_GENERATOR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  " 1. Clear all old data
  DELETE FROM zprheader.
  DELETE FROM zpritem.

  DATA: lt_headers TYPE TABLE OF zprheader,
        lt_items   TYPE TABLE OF zpritem.

  " 2. Loop 50 times to create 50 records
  DO 50 TIMES.
    " Create a new, unique ID for the header
    DATA(lv_header_uuid) = cl_system_uuid=>create_uuid_x16_static( ).

    " Create a formatted PR ID like 'PR-10001', 'PR-10002', etc.
    " sy-index is the loop counter (1, 2, 3...)
    DATA(lv_pr_id) = |PR-{ sy-index + 10000 }|.

    " Add new header data to a temporary table
    APPEND VALUE #(
      client      = sy-mandt
      pr_uuid     = lv_header_uuid
      pr_id       = lv_pr_id
      description = |Test Requisition { lv_pr_id }|
      status      = 'New'
      created_by  = sy-uname
      created_at  = utclong_current( )
    ) TO lt_headers.

    " Add a corresponding item for this header
    APPEND VALUE #(
      client        = sy-mandt
      item_uuid     = cl_system_uuid=>create_uuid_x16_static( )
      header_uuid   = lv_header_uuid
      item_number   = '0010'
      product       = |Sample Product { sy-index }|
      quantity      = sy-index " Just to make the data different
      unit_of_measure = 'PC'
    ) TO lt_items.

  ENDDO.

  " 3. Insert all records from the temporary tables at once (this is very fast)
  INSERT zprheader FROM TABLE @lt_headers.
  INSERT zpritem FROM TABLE @lt_items.

  " 4. Commit the change
  COMMIT WORK.

  out->write( |Created 50 new Purchase Requisitions.| ).

  ENDMETHOD.
ENDCLASS.
