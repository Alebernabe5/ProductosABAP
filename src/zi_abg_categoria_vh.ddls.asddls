
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ayuda de busquedas categorías'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_CATEGORIA_VH as select distinct from zabg_materiald
{
  key categoria as Categoria
}
