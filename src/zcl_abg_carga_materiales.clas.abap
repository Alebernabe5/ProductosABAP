CLASS zcl_abg_carga_materiales DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_abg_carga_materiales IMPLEMENTATION.

    METHOD if_oo_adt_classrun~main.

        DATA lt_materiales TYPE STANDARD TABLE OF zabg_materiald.

*        Datos de pruebas
        lt_materiales = VALUE #(
      ( material_id = 'MAT0000001' nombre = 'Zapatillas running Pegasus'   categoria = 'RUNNING'    marca = 'NIKE'
        talla = '42'    precio = '129.99' moneda = 'EUR' stock = 25  fecha_alta = '20260115' )
      ( material_id = 'MAT0000002' nombre = 'Zapatillas trail Speedgoat'    categoria = 'RUNNING'    marca = 'HOKA'
        talla = '43'    precio = '149.90' moneda = 'EUR' stock = 12  fecha_alta = '20260203' )
      ( material_id = 'MAT0000003' nombre = 'Camiseta técnica running'      categoria = 'RUNNING'    marca = 'ADIDAS'
        talla = 'M'     precio = '29.95'  moneda = 'EUR' stock = 60  fecha_alta = '20260210' )
      ( material_id = 'MAT0000004' nombre = 'Balón de fútbol talla 5'       categoria = 'FUTBOL'     marca = 'ADIDAS'
        talla = 'UNICA' precio = '34.99'  moneda = 'EUR' stock = 40  fecha_alta = '20260301' )
      ( material_id = 'MAT0000005' nombre = 'Botas de fútbol césped'        categoria = 'FUTBOL'     marca = 'PUMA'
        talla = '41'    precio = '89.00'  moneda = 'EUR' stock = 18  fecha_alta = '20260315' )
      ( material_id = 'MAT0000006' nombre = 'Espinilleras'                  categoria = 'FUTBOL'     marca = 'NIKE'
        talla = 'L'     precio = '14.50'  moneda = 'EUR' stock = 0   fecha_alta = '20260320' )
      ( material_id = 'MAT0000007' nombre = 'Raqueta de tenis Pure Drive'   categoria = 'TENIS'      marca = 'BABOLAT'
        talla = 'UNICA' precio = '219.00' moneda = 'EUR' stock = 7   fecha_alta = '20260402' )
      ( material_id = 'MAT0000008' nombre = 'Bote de 3 pelotas de tenis'    categoria = 'TENIS'      marca = 'WILSON'
        talla = 'UNICA' precio = '6.99'   moneda = 'EUR' stock = 150 fecha_alta = '20260405' )
      ( material_id = 'MAT0000009' nombre = 'Pala de pádel Vertex'          categoria = 'PADEL'      marca = 'BULLPADEL'
        talla = 'UNICA' precio = '259.95' moneda = 'EUR' stock = 5   fecha_alta = '20260510' )
      ( material_id = 'MAT0000010' nombre = 'Balón de baloncesto talla 7'   categoria = 'BALONCESTO' marca = 'SPALDING'
        talla = 'UNICA' precio = '39.90'  moneda = 'EUR' stock = 22  fecha_alta = '20260601' )
      ( material_id = 'MAT0000011' nombre = 'Casco de ciclismo carretera'   categoria = 'CICLISMO'   marca = 'GIRO'
        talla = 'M'     precio = '119.00' moneda = 'EUR' stock = 9   fecha_alta = '20260715' )
      ( material_id = 'MAT0000012' nombre = 'Bidón 750 ml'                  categoria = 'CICLISMO'   marca = 'ELITE'
        talla = 'UNICA' precio = '8.50'   moneda = 'EUR' stock = 3   fecha_alta = '20260801' )
    ).

    DELETE FROM zabg_materiald.

    INSERT zabg_materiald FROM TABLE @lt_materiales.

    IF sy-subrc = 0.

        out->write( |Se han insertado { lines( lt_materiales ) } registros en la tabla ZABG_MATERIALES.| ).
    else.
		out->write( |No se han podido insertar los registros en la tabla ZABG_MATERIALES.| ).
    ENDIF.


    ENDMETHOD.

ENDCLASS.
