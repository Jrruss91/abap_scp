@AbapCatalog.sqlViewName: 'ZV_CATEG_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Categorias'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view ZC_CATEGORIAS_5874
  as select from ztb_catego_5874
{

  key bi_categ    as Categoria,
      descripcion as Descripcion

}
