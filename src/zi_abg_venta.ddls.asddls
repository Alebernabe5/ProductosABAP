@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de ventas'
@Metadata.allowExtensions: true 

define view entity ZI_ABG_VENTA as select from zabg_ventas

    association [0..1] to ZI_ABG_CLIENTE as _Cliente
	on $projection.ClienteId = _Cliente.clienteId
    

    association [0..1] to ZI_ABG_MATERIAL as _Material 
    on $projection.MaterialId = _Material.MaterialId
{
    key material_id as MaterialId,
    key venta_id as VentaId,
    cliente_id as ClienteId,
    _Cliente.nombreCompleto as NombreCliente,
    _Cliente.ciudad as CiudadCliente,
    _Cliente.email as EmailCliente,
    _Cliente.nivel  as NivelCliente,
    _Material.Nombre as NombreMaterial,
    fecha as FechaVenta,
    cantidad as Cantidad,
    @Semantics.amount.currencyCode: 'Moneda'
    importe as Importe,
    moneda as Moneda,
    
    _Cliente,
    _Material
}
