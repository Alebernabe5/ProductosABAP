CLASS zcl_abg_cargar_relaciones DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_abg_cargar_relaciones IMPLEMENTATION.



  METHOD if_oo_adt_classrun~main.
    DATA lt_categorias TYPE STANDARD TABLE OF zabg_categoria WITH EMPTY KEY.
    DATA lt_ventas     TYPE STANDARD TABLE OF zabg_ventas    WITH EMPTY KEY.
    DATA lt_clientes     TYPE STANDARD TABLE OF zabg_clientes   WITH EMPTY KEY.

    " ---------- CATEGORÍAS ----------
    lt_categorias = VALUE #(
      ( categoria = 'RUNNING'    descripcion = 'Running y atletismo'      umbral_stock = 15 )
      ( categoria = 'FUTBOL'     descripcion = 'Fútbol'                   umbral_stock = 10 )
      ( categoria = 'TENIS'      descripcion = 'Tenis'                    umbral_stock = 10 )
      ( categoria = 'PADEL'      descripcion = 'Pádel'                    umbral_stock = 5  )
      ( categoria = 'BALONCESTO' descripcion = 'Baloncesto'               umbral_stock = 8  )
      ( categoria = 'CICLISMO'   descripcion = 'Ciclismo'                 umbral_stock = 5  )
      ( categoria = 'NATACION'   descripcion = 'Natación'                 umbral_stock = 20 )
    ).

    " ---------- VENTAS ----------
    lt_ventas = VALUE #(
      ( material_id = 'MAT0000001' venta_id = '0001' cliente_id = 'CLI001' fecha = '20261003' cantidad = 2 importe = '259.98' moneda = 'EUR' )
      ( material_id = 'MAT0000001' venta_id = '0002' cliente_id = 'CLI002' fecha = '20261015' cantidad = 1 importe = '129.99' moneda = 'EUR' )
      ( material_id = 'MAT0000001' venta_id = '0003' cliente_id = 'CLI001' fecha = '20261102' cantidad = 3 importe = '389.97' moneda = 'EUR' )
      ( material_id = 'MAT0000004' venta_id = '0001' cliente_id = 'CLI003' fecha = '20261010' cantidad = 5 importe = '174.95' moneda = 'EUR' )
      ( material_id = 'MAT0000004' venta_id = '0002' cliente_id = 'CLI001' fecha = '20261120' cantidad = 2 importe = '69.98'  moneda = 'EUR' )
      ( material_id = 'MAT0000007' venta_id = '0001' cliente_id = 'CLI005' fecha = '20261105' cantidad = 1 importe = '219.00' moneda = 'EUR' )
      ( material_id = 'MAT0000009' venta_id = '0001' cliente_id = 'CLI002' fecha = '20261112' cantidad = 1 importe = '259.95' moneda = 'EUR' )
      ( material_id = 'MAT0000010' venta_id = '0001' cliente_id = ''       fecha = '20261125' cantidad = 1 importe = '49.90'  moneda = 'EUR' )
      ( material_id = 'MAT0000999' venta_id = '0001' cliente_id = 'CLI003' fecha = '20261118' cantidad = 4 importe = '100.00' moneda = 'EUR' )
    ).

    " ---------- CLIENTES ----------
    lt_clientes = VALUE #(
      ( cliente_id = 'CLI001' nombre = 'Laura'  apellidos = 'García López'  email = 'laura.garcia@mail.com'
        ciudad = 'Madrid'    fecha_registro = '20250115' nivel_cliente = 'ORO'    )
      ( cliente_id = 'CLI002' nombre = 'Carlos' apellidos = 'Pérez Sanz'    email = 'carlos.perez@mail.com'
        ciudad = 'Barcelona' fecha_registro = '20250320' nivel_cliente = 'PLATA'  )
      ( cliente_id = 'CLI003' nombre = 'Ana'    apellidos = 'Martín Ruiz'   email = 'ana.martin@mail.com'
        ciudad = 'Valencia'  fecha_registro = '20250610' nivel_cliente = 'BRONCE' )
      ( cliente_id = 'CLI004' nombre = 'David'  apellidos = 'López Gil'     email = 'david.lopez@mail.com'
        ciudad = 'Sevilla'   fecha_registro = '20260105' nivel_cliente = 'BRONCE' )
      ( cliente_id = 'CLI005' nombre = 'Marta'  apellidos = 'Ruiz Navarro'  email = 'marta.ruiz@mail.com'
        ciudad = 'Madrid'    fecha_registro = '20251201' nivel_cliente = 'PLATA'  ) ).

    DELETE FROM zabg_categoria.
    DELETE FROM zabg_ventas.
    DELETE FROM zabg_clientes.
    INSERT zabg_categoria FROM TABLE @lt_categorias.
    INSERT zabg_ventas    FROM TABLE @lt_ventas.
    INSERT zabg_clientes    FROM TABLE @lt_clientes.

    out->write( |Categorías: { lines( lt_categorias ) } · Ventas: { lines( lt_ventas ) } · Clientes: { lines( lt_clientes ) }| ).




  ENDMETHOD.

ENDCLASS.
