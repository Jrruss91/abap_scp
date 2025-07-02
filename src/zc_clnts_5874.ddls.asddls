@AbapCatalog.sqlViewName: 'ZV_CLNT_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Clnts Lib'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view ZC_CLNTS_5874
  as select from ztb_clts_li_5874
{

  key id_libro,
//      id_cliente,
      count(distinct id_cliente) as Ventas

}
group by
  id_libro
//  id_cliente
