CLASS zcl_abg_test_relaciones DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PRIVATE SECTION.
    " Compara el resultado real con el esperado y lo escribe en la consola
    METHODS comprobar
      IMPORTING iv_prueba   TYPE string
                iv_real     TYPE i
                iv_esperado TYPE i
                io_out      TYPE REF TO if_oo_adt_classrun_out.
ENDCLASS.



CLASS zcl_abg_test_relaciones IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.


    DATA lv_categorias TYPE i.
    DATA lv_clientes   TYPE i.
    DATA lv_ventas     TYPE i.
    DATA lv_materiales TYPE i.
    DATA lv_inner      TYPE i.
    DATA lv_left       TYPE i.
    DATA lv_david      TYPE i.
    DATA lv_anonimas   TYPE i.
    DATA lv_noMaterial  TYPE i.



    " PRUEBA 1: ¿Se han cargado bien los datos?

    out->write( '===== 1. DATOS BASE =====' ).

    " Contar las categorías → tienen que ser 7
    SELECT COUNT(*) FROM zi_abg_categoria INTO @lv_categorias.
    comprobar( iv_prueba = `Categorías` iv_real = lv_categorias iv_esperado = 7 io_out = out ).

    " Contar los clientes → tienen que ser 5
    SELECT COUNT(*) FROM zi_abg_cliente INTO @lv_clientes.
    comprobar( iv_prueba = `Clientes` iv_real = lv_clientes iv_esperado = 5 io_out = out ).

    " Contar las ventas → tienen que ser 9
    SELECT COUNT(*) FROM zi_abg_venta INTO @lv_ventas.
    comprobar( iv_prueba = `Ventas` iv_real = lv_ventas iv_esperado = 9 io_out = out ).

    " Los materiales solo los mostramos (puedo haber creado más desde Fiori)
    SELECT COUNT(*) FROM zi_abg_material INTO @lv_materiales.
    out->write( |Materiales: { lv_materiales }| ).



    " PRUEBA 2: Los JOIN

    out->write( ` ` ).
    out->write( '===== 2. JOINS =====' ).

    " INNER JOIN: solo las ventas cuyo material existe → 9 ventas - 1 huérfana = 8
    SELECT COUNT(*) FROM zi_abg_ventas_y_mat INTO @lv_inner.
    comprobar( iv_prueba = `INNER JOIN` iv_real = lv_inner iv_esperado = 8 io_out = out ).

    " LEFT JOIN: todos los materiales, tengan ventas o no (solo lo mostramos)
    SELECT COUNT(*) FROM zi_abg_mat_y_ventas INTO @lv_left.
    out->write( |LEFT JOIN: { lv_left } filas| ).



    " PRUEBA 3: Asociaciones "a uno" [0..1]

    out->write( ` ` ).
    out->write( '===== 3. ASOCIACIONES [0..1] =====' ).

    " Selecciono todas las ventas y muestro los campos de las asociaciones
    SELECT FROM zi_abg_venta
      FIELDS MaterialId,
             VentaId,
             \_Material-Nombre                 AS Material,
             \_Material\_Categoria-Descripcion AS Categoria,
             \_Cliente-NombreCompleto          AS Cliente
      ORDER BY MaterialId, VentaId
      INTO TABLE @DATA(lt_detalle).

    " Comprobamos que hay 9 ventas
    comprobar( iv_prueba = `Ventas con nombres` iv_real = lines( lt_detalle ) iv_esperado = 9 io_out = out ).
    out->write( lt_detalle ).

    " Recorro las ventas y cuento los casos especiales
    LOOP AT lt_detalle INTO DATA(ls_venta).

      " Venta sin cliente
      IF ls_venta-Cliente IS INITIAL.
        lv_anonimas = lv_anonimas + 1.
      ENDIF.

      " Venta sin material
      IF ls_venta-Material IS INITIAL.
        lv_noMaterial = lv_noMaterial + 1.
      ENDIF.

    ENDLOOP.

    comprobar( iv_prueba = `Ventas anónimas`  iv_real = lv_anonimas  iv_esperado = 1 io_out = out ).
    comprobar( iv_prueba = `Ventas huérfanas` iv_real = lv_noMaterial iv_esperado = 1 io_out = out ).



    " PRUEBA 4: Asociaciones "a muchos" [0..*]

    out->write( ` ` ).
    out->write( '===== 4. ASOCIACIONES [0..*] =====' ).

    " Compras de Laura
    SELECT FROM zi_abg_venta
      FIELDS MaterialId,
             VentaId,
             Cantidad,
             \_Material-Nombre AS Material
      WHERE ClienteId = 'CLI001'
      INTO TABLE @DATA(lt_laura).

    comprobar( iv_prueba = `Compras de Laura` iv_real = lines( lt_laura ) iv_esperado = 3 io_out = out ).
    out->write( lt_laura ).

    " Compras de David
    SELECT COUNT(*) FROM zi_abg_venta
      WHERE ClienteId = 'CLI004'
      INTO @lv_david.

    comprobar( iv_prueba = `Compras de David` iv_real = lv_david iv_esperado = 0 io_out = out ).

    " Pegasus con _Ventas (1 material , 3 filas)
    SELECT FROM zi_abg_material
      FIELDS MaterialId,
             Nombre,
             \_Ventas-Cantidad AS CantidadVenta
      WHERE MaterialId = 'MAT0000001'
      INTO TABLE @DATA(lt_pegasus).

    comprobar( iv_prueba = `Pegasus con _Ventas (1 material → 3 filas)` iv_real = lines( lt_pegasus ) iv_esperado = 3 io_out = out ).
    out->write( lt_pegasus ).

  ENDMETHOD.



  METHOD comprobar.

    " Si el resultado coincide con lo esperado  OK; si no FALLO
    IF iv_real = iv_esperado.
      io_out->write( | OK     { iv_prueba }: { iv_real } (esperado { iv_esperado })| ).
    ELSE.
      io_out->write( | FALLO  { iv_prueba }: { iv_real } (esperado { iv_esperado })| ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
