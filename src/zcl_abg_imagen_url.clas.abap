CLASS zcl_abg_imagen_url DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_sadl_exit_calc_element_read.

  PROTECTED SECTION.
  PRIVATE SECTION.

    CONSTANTS c_ruta_servicio TYPE string
        VALUE '/sap/opu/odata4/sap/zui_abg_material_04/srvd/sap/zui_abg_material/0001/'.
ENDCLASS.



CLASS zcl_abg_imagen_url IMPLEMENTATION.
  METHOD if_sadl_exit_calc_element_read~calculate.

    DATA lt_materiales TYPE STANDARD TABLE OF zc_abg_material WITH DEFAULT KEY.
    lt_materiales = CORRESPONDING #( it_original_data ).

    LOOP AT lt_materiales ASSIGNING FIELD-SYMBOL(<ls_material>).
       IF <ls_material>-ImagenNombre IS NOT INITIAL.
      <ls_material>-ImagenUrl = |{ c_ruta_servicio }Material(MaterialId='{ <ls_material>-MaterialId }',IsActiveEntity=true)/Imagen|.
    ENDIF.
  ENDLOOP.
  " Devuelvo los datos con ImagenUrl ya rellenado
  ct_calculated_data = CORRESPONDING #( lt_materiales ).
ENDMETHOD.

METHOD if_sadl_exit_calc_element_read~get_calculation_info.
  LOOP AT it_requested_calc_elements INTO DATA(lv_elemento).
    IF lv_elemento = 'IMAGENURL'.
      " Para montar la URL necesito el código del material
      INSERT `MATERIALID`   INTO TABLE et_requested_orig_elements.
      " Y el nombre del archivo, para saber si tiene foto
      INSERT `IMAGENNOMBRE` INTO TABLE et_requested_orig_elements.
    ENDIF.
  ENDLOOP.
ENDMETHOD.

ENDCLASS.
