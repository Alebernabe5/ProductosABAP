@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ayuda busqueda de marcas'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ABG_MARCA_VH as select distinct from zabg_materiald
{
    key marca as Marca
}
