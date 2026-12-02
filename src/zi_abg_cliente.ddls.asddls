@EndUserText.label: 'Vista de Clientes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_CLIENTE as select from zabg_clientes

//    association [0..*] to ZI_ABG_VENTA as _Ventas
//    on $projection.clienteId = _Ventas.clienteId
{
    key cliente_id as clienteId,
    nombre as nombre,
    apellidos as apellido,
    concat_with_space ( nombre, apellidos, 1 ) as nombreCompleto,
    email as email,
    ciudad as ciudad,
    fecha_registro as fechaRegistro,
    nivel_cliente as nivel
//	_Ventas
}
