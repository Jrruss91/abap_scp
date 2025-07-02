@AbapCatalog.sqlViewName: 'ZV_LIB_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Libros'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@UI.headerInfo: {typeName: 'Libro',
                 typeNamePlural: 'Libros',
         title: {type: #STANDARD,
         value: 'Titulo'},
   description: {type: #STANDARD,
                 value: 'Autor'},
     imageUrl: 'Imagen'
}
define view ZC_LIBROS_5874
  as select from    ztb_libros_5874 as Libros
    inner join      ztb_catego_5874 as catego on Libros.bi_categ = catego.bi_categ
    left outer join ZC_CLNTS_5874   as Ventas on Libros.id_libro = Ventas.id_libro
  association [0..*] to ZC_CLIENTES_5874 as _Clientes on $projection.IdLibro = _Clientes.IdLibro
{

  key Libros.id_libro  as IdLibro,
      Libros.titulo    as Titulo,
      //      upper(Libros.titulo) as Titulo,
      Libros.bi_categ  as Categoria,
      Libros.autor     as Autor,
      Libros.editorial as Editorial,
      Libros.idioma    as Idioma,
      Libros.paginas   as Paginas,
      @Semantics.amount.currencyCode: 'moneda'
      Libros.precio    as Precio,
      case when Ventas.Ventas < 1 then 0
           when Ventas.Ventas = 1 then 1
           when Ventas.Ventas = 2 then 2
           when Ventas.Ventas > 2 then 3
      else 0
      end              as Ventas,
      case Ventas.Ventas
         when 0 then ''
         else ''
         end           as Text,
      @Semantics.currencyCode: true
      Libros.moneda,
      Libros.formato,
      catego.descripcion,
      Libros.url       as Imagen,
      _Clientes

}
