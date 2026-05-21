@EndUserText.label: 'Table function - Reservations'
define table function zr_ter_reservations_tf
// with parameters parameter_name : parameter_type
returns {
  mandt : abap.clnt;
  rsnum : rsnum;
  matnr : matnr;
  maktx : maktx;

}
implemented by method
  ZCL_ter_Process_ORDER=>Get_reservation_detail;
