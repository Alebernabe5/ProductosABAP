@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Resumen de ventas por material'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_VENTAS_RESUMEN as select from zabg_ventas
{
    key material_id as MaterialId,
    count( * ) as NumeroVentas,
    sum( cantidad ) as UnidadesVendidas,
    @Semantics.amount.currencyCode: 'Moneda'
    sum( importe ) as TotalVendido,
    moneda as Moneda
}
group by material_id, moneda
