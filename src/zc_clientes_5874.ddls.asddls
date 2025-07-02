@AbapCatalog.sqlViewName: 'ZV_CLIEN_5874'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Definition - Clientes'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@UI.headerInfo: {typeName: 'Cliente',
                 typeNamePlural: 'Clientes',
         title: {type: #STANDARD,
         value: 'NombreCompleto'},
   description: {type: #STANDARD,
                 value: 'IdCliente'},
     imageUrl: 'Imagen'
}
define view ZC_CLIENTES_5874
  as select from ztb_client_5874  as Clientes
    inner join   ztb_clts_li_5874 as clnts on clnts.id_cliente = Clientes.id_cliente
{

  key clnts.id_libro                                            as IdLibro,
  key Clientes.id_cliente                                       as IdCliente,
  key Clientes.tipo_acceso                                      as Acceso,
      Clientes.nombre                                           as Nombre,
      Clientes.apellidos                                        as Apellido,
      Clientes.email                                            as Email,
      Clientes.url                                              as Imagen,
      concat_with_space(Clientes.nombre, Clientes.apellidos, 1) as NombreCompleto


}
