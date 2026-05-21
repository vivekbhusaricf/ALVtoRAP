@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root entity view Process order details'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_TER_PROCESSORDERDETAILS
  as select from afko as OrderHeader
    inner join   aufk as OrderMaster on  OrderMaster.aufnr = OrderHeader.aufnr
                                     and OrderMaster.autyp = '40'
  association     to zr_ter_reservations_tf        as _Reservation on  $projection.rsnum = _Reservation.rsnum
  association [1] to I_ProductText                as _Text        on  $projection.plnbez = _Text.Product
                                                                  and _Text.Language     = $session.system_language
  association     to ZR_TER_PROCESSORDERSTATUS_TF as _Status      on  $projection.objnr = _Status.objnr
{
  key  OrderHeader.aufnr,
       OrderHeader.gstrs,
       OrderHeader.gltrs,
       OrderHeader.rsnum,
       @Semantics.quantity.unitOfMeasure: 'gmein'
       OrderHeader.gamng,
       OrderHeader.gmein,
       OrderHeader.plnbez,
       OrderHeader.aufpl,
       OrderHeader.aprio,
       OrderHeader.gluzs,
       OrderHeader.gsuzs,
       OrderHeader.cy_seqnr,
       OrderHeader.stlal,
       OrderHeader.klvari,
       OrderMaster.objnr,
       //  OrderMaster.werks ,  ///new
       _Reservation,
       _Text,
       _Status
}
