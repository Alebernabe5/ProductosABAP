@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Materiales deportivos-proyeccion'
@Metadata.allowExtensions: true
define root view entity ZC_ABG_MATERIAL
  provider contract transactional_query
  as projection on ZI_ABG_MATERIAL
{
  key     MaterialId,
          Nombre,
          Categoria,
          CategoriaDescripcion,
          Marca,
          Talla,
          @Semantics.amount.currencyCode: 'Moneda'
          Precio,
          Moneda,
          Stock,
          UmbralStock,
          StockCriticality,
          FechaAlta,
          Imagen,
          ImagenMime,
          ImagenNombre,
          NumeroVentas,
          UnidadesVendidas,
          @Semantics.amount.currencyCode: 'MonedaVentas'
          TotalVendido,
          MonedaVentas,

          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_ABG_IMAGEN_URL'
          @Semantics.imageUrl: true
  virtual ImagenUrl : abap.char(255),

          CreatedBy,
          CreatedAt,
          LocalLastChangedBy,
          LocalLastChangedAt,
          LastChangedAt,

          _Categoria,
          _Ventas
}
