@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Todos los materiales y sus ventas'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_MAT_Y_VENTAS
  as select from    zabg_materiald as m
    left outer join zabg_ventas    as v on v.material_id = m.material_id
{
  key m.material_id             as MaterialId,
  key v.venta_id                as VentaId,
      m.nombre                  as Nombre,
      m.categoria               as Categoria,
      v.fecha                   as FechaVenta,
      coalesce( v.cantidad, 0 ) as Cantidad,
      @Semantics.amount.currencyCode: 'Moneda'
      v.importe                 as Importe,
      v.moneda                  as Moneda,
      case
          when v.venta_id is null then 'NO'
      else 'SI'
      end                       as TieneVentas
}
