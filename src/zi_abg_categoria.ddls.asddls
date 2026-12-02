@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de Categorias'
define view entity ZI_ABG_CATEGORIA as select from zabg_categoria
{
    key categoria as categoria,
    descripcion as descripcion,
    umbral_stock as Umbral_Stock
}
