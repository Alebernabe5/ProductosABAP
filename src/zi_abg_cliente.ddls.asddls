@EndUserText.label: 'Vista de Clientes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_CLIENTE
  as select from zabg_clientes

  association [0..*] to ZI_ABG_VENTA as _Ventas on $projection.ClienteId = _Ventas.ClienteId
{
  key cliente_id                                 as ClienteId,
      nombre                                     as Nombre,
      apellidos                                  as Apellido,
      concat_with_space ( nombre, apellidos, 1 ) as NombreCompleto,
      email                                      as Email,
      ciudad                                     as Ciudad,
      fecha_registro                             as FechaRegistro,
      nivel_cliente                              as Nivel,
      _Ventas
}
