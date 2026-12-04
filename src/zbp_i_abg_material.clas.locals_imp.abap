
 CLASS lhc_Material DEFINITION INHERITING FROM cl_abap_behavior_handler.
   PRIVATE SECTION.



     METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
       REQUEST requested_authorizations FOR Material RESULT result.
     METHODS validarPrecio FOR VALIDATE ON SAVE
        keys FOR Material~validarPrecio.

     METHODS validarStock FOR VALIDATE ON SAVE
        keys FOR Material~validarStock.
     METHODS setFechaAlta FOR DETERMINE ON MODIFY
        keys FOR Material~setFechaAlta.
     METHODS setMoneda FOR DETERMINE ON MODIFY
        keys FOR Material~setMoneda.
     METHODS calcularCriticidad FOR DETERMINE ON MODIFY
        keys FOR Material~calcularCriticidad.
     METHODS reponerStock FOR MODIFY
        keys FOR ACTION Material~reponerStock RESULT result.

 ENDCLASS.

 CLASS lhc_Material IMPLEMENTATION.



   METHOD get_global_authorizations.

     IF requested_authorizations-%create = if_abap_behv=>mk-on.
       result-%create = if_abap_behv=>auth-allowed.
     ENDIF.

     IF requested_authorizations-%update = if_abap_behv=>mk-on.
       result-%update = if_abap_behv=>auth-allowed.
     ENDIF.

     IF requested_authorizations-%delete = if_abap_behv=>mk-on.
       result-%delete = if_abap_behv=>auth-allowed.
     ENDIF.
     IF requested_authorizations-%action-Edit = if_abap_behv=>mk-on.
       result-%action-Edit = if_abap_behv=>auth-allowed.
     ENDIF.
     IF requested_authorizations-%action-reponerStock = if_abap_behv=>mk-on.
      result-%action-reponerStock = if_abap_behv=>auth-allowed.
    ENDIF.
   ENDMETHOD.

   METHOD validarPrecio.

     READ ENTITIES OF zi_abg_material IN LOCAL MODE
       ENTITY Material
         FIELDS ( Precio )
         WITH CORRESPONDING #( keys )
       RESULT DATA(lt_materiales).

     LOOP AT lt_materiales INTO DATA(ls_material).

       APPEND VALUE #( %tky        = ls_material-%tky
                       %state_area = 'VALIDAR_PRECIO' )
              TO reported-material.

       IF ls_material-Precio <= 0.


         APPEND VALUE #( %tky = ls_material-%tky )
                TO failed-material.


         APPEND VALUE #( %tky            = ls_material-%tky
                         %state_area     = 'VALIDAR_PRECIO'
                         %msg            = new_message_with_text(
                                             severity = if_abap_behv_message=>severity-error
                                             text     = 'El precio debe ser mayor que 0' )
                         %element-Precio = if_abap_behv=>mk-on )
                TO reported-material.

       ENDIF.

     ENDLOOP.

   ENDMETHOD.

   METHOD validarStock.


     READ ENTITIES OF zi_abg_material IN LOCAL MODE
       ENTITY Material
         FIELDS ( Stock )
         WITH CORRESPONDING #( keys )
       RESULT DATA(lt_materiales).


     LOOP AT lt_materiales INTO DATA(ls_material).


       APPEND VALUE #( %tky        = ls_material-%tky
                       %state_area = 'VALIDAR_STOCK' )
              TO reported-material.


       IF ls_material-Stock < 0.

         APPEND VALUE #( %tky = ls_material-%tky )
                TO failed-material.

         APPEND VALUE #( %tky           = ls_material-%tky
                         %state_area    = 'VALIDAR_STOCK'
                         %msg           = new_message_with_text(
                                            severity = if_abap_behv_message=>severity-error
                                            text     = 'El stock no puede ser negativo' )
                         %element-Stock = if_abap_behv=>mk-on )
                TO reported-material.

       ENDIF.

     ENDLOOP.
   ENDMETHOD.

   METHOD setFechaAlta.

     READ ENTITIES OF zi_abg_material IN LOCAL MODE
       ENTITY Material
         FIELDS ( FechaAlta )
         WITH CORRESPONDING #( keys )
       RESULT DATA(lt_materiales).

     DELETE lt_materiales WHERE FechaAlta IS NOT INITIAL.


     CHECK lt_materiales IS NOT INITIAL.

     MODIFY ENTITIES OF zi_abg_material IN LOCAL MODE
       ENTITY Material
         UPDATE FIELDS ( FechaAlta )
         WITH VALUE #( FOR ls_material IN lt_materiales
                       ( %tky      = ls_material-%tky
                         FechaAlta = cl_abap_context_info=>get_system_date( ) ) )
       REPORTED DATA(lt_reported).

     reported = CORRESPONDING #( DEEP lt_reported ).
   ENDMETHOD.

   METHOD setMoneda.
     READ ENTITIES OF zi_abg_material IN LOCAL MODE
       ENTITY Material
 		FIELDS ( Moneda )
 		WITH CORRESPONDING #( keys )
 	  RESULT DATA(lt_materiales).
     	
     	DELETE lt_materiales WHERE Moneda IS NOT INITIAL.
     	
     	CHECK lt_materiales IS NOT INITIAL.
     	
     	MODIFY ENTITIES OF zi_abg_material IN LOCAL MODE
     	  ENTITY Material
     	  UPDATE FIELDS ( moneda )
     	  WITH VALUE #( FOR ls_material IN lt_materiales
     					( %tky      = ls_material-%tky
     					  Moneda = 'EUR' ) )
     REPORTED DATA(lt_reported).

   ENDMETHOD.

   METHOD calcularCriticidad.


   ENDMETHOD.

   METHOD reponerStock.

*        LEo el stock de los materiales
     READ ENTITIES OF zi_abg_material IN LOCAL MODE
          ENTITY Material
          FIELDS ( Stock )
          WITH CORRESPONDING #( keys )
          RESULT DATA(lt_materiales).

     DATA lt_cambios TYPE TABLE FOR UPDATE zi_abg_material.

*     Recorro el material, compruebo unidades y calculo el stock
     LOOP AT lt_materiales INTO DATA(ls_material).

       DATA(lv_unidades) = keys[ KEY id %tky = ls_material-%tky ]-%param-Unidades.

       IF lv_unidades <= 0.
         APPEND VALUE #( %tky = ls_material-%tky ) TO failed-material.
         				
         		  APPEND VALUE #( %tky           = ls_material-%tky
         						  %msg           = new_message_with_text(
         											 severity = if_abap_behv_message=>severity-error
         											 text     = 'El número de unidades a reponer debe ser mayor que 0' ) )
         						
         				 TO reported-material.
         				 CONTINUE.
       		ENDIF.
       				
       		
       		  APPEND VALUE #( %tky      = ls_material-%tky
       						  Stock     = ls_material-Stock + lv_unidades ) TO lt_cambios.
     		ENDLOOP.

*     Modifico el stock
     MODIFY ENTITIES OF zi_abg_material IN LOCAL MODE
           ENTITY Material
             UPDATE FIELDS ( Stock )
             WITH lt_cambios.

*    Devuelvo los materiales actualizados
        READ ENTITIES OF zi_abg_material IN LOCAL MODE
			 ENTITY Material
			 ALL FIELDS
			 WITH CORRESPONDING #( keys )
		   RESULT DATA(lt_actualizados).
		
		result = VALUE #( FOR ls_act IN lt_actualizados
                      ( %tky   = ls_act-%tky
                        %param = ls_act ) ).

   ENDMETHOD.

 ENDCLASS.
