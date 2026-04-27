*Store Acknowledgement Behavior Impl
CLASS lhc_StoreAck DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS update FOR MODIFY IMPORTING entities FOR UPDATE StoreAck.
    METHODS ValidateActualQty FOR VALIDATE ON SAVE IMPORTING keys FOR StoreAck~ValidateActualQty.
    METHODS SetHeaderTextOnSave FOR DETERMINE ON SAVE IMPORTING keys FOR StoreAck~SetHeaderTextOnSave.
    METHODS UpdateHeaderText FOR MODIFY IMPORTING keys FOR ACTION StoreAck~UpdateHeaderText RESULT result.
    METHODS ExcelUpload FOR MODIFY IMPORTING keys FOR ACTION StoreAck~ExcelUpload RESULT result.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION IMPORTING keys REQUEST requested_authorizations FOR StoreAck RESULT result.
ENDCLASS.
CLASS lhc_StoreAck IMPLEMENTATION.
  METHOD update.
  ENDMETHOD.
  METHOD ValidateActualQty.
    READ ENTITIES OF zi_storeacknowledgement IN LOCAL MODE
      ENTITY StoreAck FIELDS ( ActualReceiptQuantity )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_data) FAILED DATA(lt_fail).
    LOOP AT lt_data INTO DATA(ls).
      IF ls-ActualReceiptQuantity < 0.
        APPEND VALUE #( %%tky = ls-%%tky ) TO failed-StoreAck.
        APPEND VALUE #( %%tky = ls-%%tky %%msg = new_message_with_text( severity = if_abap_behv_message=>severity-error text = chr(39)+chr(39) ) ) TO reported-StoreAck.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  METHOD SetHeaderTextOnSave.
    READ ENTITIES OF zi_storeacknowledgement IN LOCAL MODE
      ENTITY StoreAck FIELDS ( MaterialDocument MaterialDocumentYear ActualReceiptQuantity EntryUnit )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_data) FAILED DATA(lt_fail).
    LOOP AT lt_data INTO DATA(ls).
      CHECK ls-ActualReceiptQuantity > 0.
      DATA(lv_hdr) = CONV char50( ls-ActualReceiptQuantity ).
      CONCATENATE chr(39)+Store Ack:' lv_hdr ls-EntryUnit INTO DATA(lv_text) SEPARATED BY space.
      UPDATE mkpf SET bktxt = lv_text WHERE mblnr = ls-MaterialDocument AND mjahr = ls-MaterialDocumentYear.
    ENDLOOP.
  ENDMETHOD.
  METHOD UpdateHeaderText.
    READ ENTITIES OF zi_storeacknowledgement IN LOCAL MODE
      ENTITY StoreAck FIELDS ( MaterialDocument MaterialDocumentYear ActualReceiptQuantity EntryUnit )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_data) FAILED DATA(lt_fail).
    LOOP AT lt_data INTO DATA(ls).
      DATA(lv_hdr) = CONV char50( ls-ActualReceiptQuantity ).
      CONCATENATE chr(39)+Store Ack:' lv_hdr ls-EntryUnit INTO DATA(lv_text) SEPARATED BY space.
      UPDATE mkpf SET bktxt = lv_text WHERE mblnr = ls-MaterialDocument AND mjahr = ls-MaterialDocumentYear.
      APPEND VALUE #( %%tky = ls-%%tky %%param = ls ) TO result.
    ENDLOOP.
  ENDMETHOD.
  METHOD ExcelUpload.
  ENDMETHOD.
  METHOD get_instance_authorizations.
  ENDMETHOD.
ENDCLASS.