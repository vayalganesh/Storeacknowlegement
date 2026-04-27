@EndUserText.label: Store Acknowledgement Excel Upload Parameter
define abstract entity ZStoreAck_UploadParam
{
  FileContent : abap.string(0);
  FileName    : abap.char(255);
  MimeType    : abap.char(100);
}
