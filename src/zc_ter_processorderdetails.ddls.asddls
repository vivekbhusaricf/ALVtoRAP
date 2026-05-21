@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view Process order details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_TER_PROCESSORDERDETAILS
  provider contract transactional_query
  as projection on ZI_TER_PROCESSORDERDETAILS
{
  key       aufnr,
  key       vornr,
            WorkCenter,
            Plant,
            SupplyArea,
            arbid,
            objnr,
            pvzkn,
            fsavd,
            fsavz,
            gstrs,
            gltrs,
            rsnum,
            @Semantics.quantity.unitOfMeasure: 'gmein'
            gamng,
            gmein,
            plnbez,
            aprio,
            gluzs,
            gsuzs,
            cy_seqnr,
            stlal,
            matnr,
            maktx,
            ProductName,
            status,
            po_closed,
            @Consumption.filter.defaultValue: ' '
            po_deleted,
            @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_RAM_READ_TEXT'
  virtual   ltext :abap.string( 1000 ),
            klvari

}
