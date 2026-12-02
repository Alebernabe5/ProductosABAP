@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ventas y material'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_VENTAS_Y_MAT as select from zabg_materiald as m
    inner join zabg_ventas as v on v.material_id = m.material_id
{
    key m.material_id as MaterialId,
    key v.venta_id as  VentaId,
    m.nombre as Nombre,
    m.categoria as Categoria,
    v.fecha as Fecha,
    v.cantidad as Cantidad,
    @Semantics.amount.currencyCode : 'Moneda'
    v.importe as Importe,
    v.moneda as Moneda
    
}
