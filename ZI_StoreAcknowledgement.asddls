@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: Store Acknowledgement Root View
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_StoreAcknowledgement
  as select from I_MaterialDocumentHeader_2 as Header
    inner join I_MaterialDocumentItem_2 as Item
      on Header.MaterialDocument=Item.MaterialDocument
      and Header.MaterialDocumentYear=Item.MaterialDocumentYear
{
  key Item.MaterialDocument as MaterialDocument,
  key Item.MaterialDocumentYear as MaterialDocumentYear,
  key Item.MaterialDocumentItem as MaterialDocumentItem,
      Header.MaterialDocumentHeaderText as MaterialDocumentHeaderText,
      Item.Plant as Plant,
      Item.GoodsMovementType as GoodsMovementType,
      Item.Material as Material,
      Item.MaterialName as MaterialDescription,
      Item.QuantityInEntryUnit as ReceiptQuantity,
      Item.EntryUnit as EntryUnit,
      cast(0 as abap.dec(13,3)) as ActualReceiptQuantity,
      Item.PurchaseOrder as PurchaseOrder,
      Item.PurchaseOrderItem as PurchaseOrderItem,
      Item.Supplier as Supplier,
      Item.IsReversedGoodsMovement as IsReversedGoodsMovement,
      _Plant,_Material,_Supplier
}
where Header.MaterialDocumentHeaderText='' and Item.GoodsMovementType='101' and Item.IsReversedGoodsMovement=''
