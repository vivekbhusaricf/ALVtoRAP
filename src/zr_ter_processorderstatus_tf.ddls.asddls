@EndUserText.label: 'Table function - Process order status'
define table function ZR_TER_PROCESSORDERSTATUS_TF
// with parameters parameter_name : parameter_type
returns {
  mandt  : abap.clnt;
  objnr  : j_objnr;
  status : abap.sstring( 650 );
  po_closed : zter_closed_flag;
  po_deleted      : zter_deleted_flag;
  
}
implemented by method zcl_ter_process_order=>get_status;
