@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: Store Acknowledgement Projection View
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define root view entity ZC_StoreAcknowledgement
  provider contract transactional_query
  as projection on ZI_StoreAcknowledgement
{
  key MaterialDocument,
  key MaterialDocumentYear,
  key MaterialDocumentItem,
      MaterialDocumentHeaderText,
      DocumentDate,
      PostingDate,
      Plant,
      GoodsMovementType,
      Material,
      MaterialDescription,
      ReceiptQuantity,
      EntryUnit,
      ActualReceiptQuantity,
      PurchaseOrder,
      PurchaseOrderItem,
      Supplier,
      IsReversedGoodsMovement,
      ReversedMaterialDocument,
      _Plant,_Material,_Supplier
}
