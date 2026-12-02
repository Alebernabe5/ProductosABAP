@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de ventas'
@Metadata.allowExtensions: true 

define view entity ZI_ABG_VENTA as select from zabg_ventas

    association [0..1] to ZI_ABG_CLIENTE as _Cliente
	on $projection.clienteId = _Cliente.clienteId
    

    association [0..1] to ZI_ABG_MATERIAL as _Material 
    on $projection.materialId = _Material.MaterialId
{
    key material_id as materialId,
    key venta_id as ventaId,
    cliente_id as clienteId,
    _Cliente.nombreCompleto as nombreCliente,
    _Cliente.ciudad as ciudadCliente,
    _Cliente.email as emailCliente,
    _Cliente.nivel  as nivelCliente,
    _Material.Nombre as nombreMaterial,
    fecha as fechaVenta,
    cantidad as cantidad,
    @Semantics.amount.currencyCode: 'Moneda'
    importe as importe,
    moneda as moneda,
    
    _Cliente,
    _Material
}
