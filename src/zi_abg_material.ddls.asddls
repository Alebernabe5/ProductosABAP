@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista para materiales deportivos'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_ABG_MATERIAL
  as select from zabg_materiald

  association [0..1] to ZI_ABG_CATEGORIA as _Categoria on $projection.Categoria = _Categoria.Categoria

  association [0..*] to ZI_ABG_VENTA     as _Ventas    on $projection.MaterialId = _Ventas.MaterialId
  
  association [0..1] to ZI_ABG_VENTAS_RESUMEN as _Resumen on $projection.MaterialId = _Resumen.MaterialId
{
  key material_id             as MaterialId,

      nombre                  as Nombre,
      categoria               as Categoria,
      marca                   as Marca,
      talla                   as Talla,
      @Semantics.amount.currencyCode: 'Moneda'
      precio                  as Precio,
      moneda                  as Moneda,
      stock                   as Stock,
      fecha_alta              as FechaAlta,
      @Semantics.largeObject: { mimeType: 'ImagenMime',
                                fileName: 'ImagenNombre',
                                acceptableMimeTypes: [ 'image/png', 'image/jpeg' ],
                                contentDispositionPreference: #INLINE }
      imagen                  as Imagen,
      @Semantics.mimeType: true
      imagen_type             as ImagenMime,
      imagen_nombre           as ImagenNombre,


      @Semantics.user.createdBy: true
      created_by              as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at              as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by   as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at   as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at         as LastChangedAt,

      _Categoria.Descripcion  as CategoriaDescripcion,
      _Categoria.Umbral_Stock as UmbralStock,
      
//      Resumen de ventas
	  coalesce(_Resumen.NumeroVentas, 0) as NumeroVentas,
	  coalesce(_Resumen.UnidadesVendidas, 0) as UnidadesVendidas,
	  @Semantics.amount.currencyCode: 'MonedaVentas'
	  _Resumen.TotalVendido as TotalVendido,
	  _Resumen.Moneda as MonedaVentas,


      case
        when stock = 0 then 1
        when stock < coalesce(_Categoria.Umbral_Stock, 10) then 2
        
      else 3    
      end                     as StockCriticality,

//        Asociaciones
      _Categoria,
      _Ventas,
      _Resumen 

}
