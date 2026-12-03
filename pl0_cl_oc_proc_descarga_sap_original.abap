CLASS /vwk/pl0_cl_oc_proc_descarga DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES tyt_work_ids TYPE /vwk/pl0_cl_oc_proc_ficheros=>tyt_work_ids .
    TYPES:
      ty_file_ids TYPE STANDARD TABLE OF /vwk/pl0toc_file-file_id WITH EMPTY KEY .

    TYPES:
      BEGIN OF ty_issue,
        work_id TYPE /vwk/pl0toc_work-work_id,
        message TYPE string,
      END OF ty_issue .

    TYPES:
       tyt_issues   TYPE STANDARD TABLE OF ty_issue WITH EMPTY KEY .

    TYPES:
      tyt_messages     TYPE STANDARD TABLE OF string WITH EMPTY KEY .

    TYPES:
      tyt_api_messages TYPE STANDARD TABLE OF bapiret2 WITH EMPTY KEY .

    TYPES:
      BEGIN OF ty_document,
        work_id            TYPE /vwk/pl0toc_work-work_id,
        phase              TYPE /vwk/pl0toc_work-phase,
        operation          TYPE /vwk/pl0toc_work-work_type,
        step               TYPE /vwk/pl0toc_work-last_ok_step,
        delivery           TYPE vbeln_vl,
        material_document  TYPE bapi2017_gm_head_ret-mat_doc,
        document_year      TYPE bapi2017_gm_head_ret-doc_year,
        transfer_order     TYPE tanum,
        hu                 TYPE bapihukey-hu_exid,
        status             TYPE /vwk/pl0toc_work-work_status,
        movement_committed TYPE abap_bool,
        step_committed     TYPE abap_bool,
        journal_confirmed  TYPE abap_bool,
      END OF ty_document .

    TYPES:
      tyt_documents TYPE STANDARD TABLE OF ty_document WITH EMPTY KEY .

    TYPES:
      BEGIN OF ty_result,
        preparation_done          TYPE abap_bool,
        logistics_executed        TYPE abap_bool,
        execution_complete        TYPE abap_bool,
        finalization_pending      TYPE abap_bool,
        completed_file_ids        TYPE ty_file_ids,
        failed_file_ids           TYPE ty_file_ids,
        completed_work_ids        TYPE tyt_work_ids,
        execution_failed_work_ids TYPE tyt_work_ids,
        documents                 TYPE tyt_documents,
        api_messages              TYPE tyt_api_messages,
        prepared_work_ids         TYPE tyt_work_ids,
        pending_work_ids          TYPE tyt_work_ids,
        failed_work_ids           TYPE tyt_work_ids,
        issues                    TYPE tyt_issues,
        notification_warnings     TYPE tyt_messages,
        text_warnings             TYPE tyt_messages,
      END OF ty_result .

    CONSTANTS gc_source_role TYPE /vwk/pl0toc_work-work_role VALUE 'S' ##NO_TEXT.
    CONSTANTS gc_work_type TYPE /vwk/pl0toc_work-work_type VALUE 'FIS_CALC' ##NO_TEXT.
    CONSTANTS gc_pending TYPE /vwk/pl0toc_work-work_status VALUE 'N' ##NO_TEXT.
    CONSTANTS gc_phase_fis TYPE /vwk/pl0toc_work-phase VALUE 'FIS' ##NO_TEXT.
    CONSTANTS gc_phase_lin TYPE /vwk/pl0toc_work-phase VALUE 'LIN' ##NO_TEXT.
    CONSTANTS gc_phase_cha TYPE /vwk/pl0toc_work-phase VALUE 'CHA' ##NO_TEXT.
    CONSTANTS gc_phase_pin TYPE /vwk/pl0toc_work-phase VALUE 'PIN' ##NO_TEXT.
    CONSTANTS gc_phase_mon TYPE /vwk/pl0toc_work-phase VALUE 'MON' ##NO_TEXT.
    CONSTANTS gc_file_fis TYPE /vwk/pl0toc_file-file_type VALUE 'FIS' ##NO_TEXT.
    CONSTANTS gc_file_blocked TYPE /vwk/pl0toc_file-process_status VALUE 'B' ##NO_TEXT.
    CONSTANTS gc_ampliacion TYPE /vwk/pl0toc_cons-ampliacion VALUE 'ZOC_DESC' ##NO_TEXT.
    CONSTANTS gc_email_field TYPE /vwk/pl0toc_cons-campo VALUE 'EMAIL_ERRORES' ##NO_TEXT.
    CONSTANTS gc_chunk_field TYPE /vwk/pl0toc_cons-campo VALUE 'NUM_REGS_ITER' ##NO_TEXT.
    CONSTANTS gc_default_chunk TYPE i VALUE 1000 ##NO_TEXT.
    CONSTANTS gc_group_role TYPE /vwk/pl0toc_work-work_role VALUE 'G' ##NO_TEXT.
    CONSTANTS gc_running TYPE /vwk/pl0toc_work-work_status VALUE 'R' ##NO_TEXT.
    CONSTANTS gc_confirmed TYPE /vwk/pl0toc_work-work_status VALUE 'O' ##NO_TEXT.
    CONSTANTS gc_failed TYPE /vwk/pl0toc_work-work_status VALUE 'E' ##NO_TEXT.
    CONSTANTS gc_uncertain TYPE /vwk/pl0toc_work-work_status VALUE 'U' ##NO_TEXT.
    CONSTANTS:
      " Plan local: estos valores no son dominios ni estados persistidos de WORK
      gc_op_baja          TYPE c LENGTH 8 VALUE 'ISS_REAL' ##NO_TEXT,
      gc_op_baja_ficticia TYPE c LENGTH 8 VALUE 'ISS_FICT',
      gc_op_baja_legacy   TYPE c LENGTH 8 VALUE 'ISSUE'.
    CONSTANTS:
      gc_op_alta          TYPE c LENGTH 8 VALUE 'RECEIPT' ##NO_TEXT.
    CONSTANTS:
      gc_op_negativa      TYPE c LENGTH 8 VALUE 'NEGATIVE' ##NO_TEXT.
    CONSTANTS gc_almacen TYPE lqua-lgnum VALUE '463' ##NO_TEXT.
    CONSTANTS gc_max_alternatives TYPE i VALUE 4 ##NO_TEXT.
    CONSTANTS gc_cost_center TYPE kostl VALUE '0000090510' ##NO_TEXT.
    CONSTANTS gc_fictitious_plant TYPE werks_d VALUE '4900' ##NO_TEXT.
    CONSTANTS gc_goods_movement_code TYPE bapi2017_gm_code-gm_code VALUE '03' ##NO_TEXT.
    CONSTANTS gc_pack_material TYPE matnr VALUE 'FASS' ##NO_TEXT.
    CONSTANTS gc_hu_inbound TYPE vekp-vpobj VALUE '03' ##NO_TEXT.
    CONSTANTS gc_packing_item_category TYPE pstyv_vl VALUE 'ZELP' ##NO_TEXT.
    CONSTANTS gc_final_storage TYPE lqua-lgtyp VALUE 'FOC' ##NO_TEXT.
*    CONSTANTS gc_interim_storage TYPE lqua-lgtyp VALUE '911' ##NO_TEXT.
*    CONSTANTS gc_interim_bin TYPE lgpla VALUE '0000090510' ##NO_TEXT.
*    CONSTANTS gc_relocation_type TYPE bwlvs VALUE '999' ##NO_TEXT.
    CONSTANTS gc_text_head_field TYPE /vwk/pl0toc_cons-campo VALUE 'TEXT_ID_HEAD' ##NO_TEXT.
    CONSTANTS gc_text_item_field TYPE /vwk/pl0toc_cons-campo VALUE 'TEXT_ID_ITEM' ##NO_TEXT.
    CONSTANTS gc_text_head_object TYPE thead-tdobject VALUE 'VBBK' ##NO_TEXT.
    CONSTANTS gc_text_item_object TYPE thead-tdobject VALUE 'VBBP' ##NO_TEXT.
    CONSTANTS gc_step_movement TYPE /vwk/pl0toc_log2-fase VALUE 'GOOD_MVT' ##NO_TEXT.
    CONSTANTS gc_step_map TYPE /vwk/pl0toc_log2-fase VALUE 'MAP_ITEMS' ##NO_TEXT.
    CONSTANTS gc_step_trace TYPE /vwk/pl0toc_log2-fase VALUE 'ITEM_TRACE' ##NO_TEXT.
    CONSTANTS gc_step_texts TYPE /vwk/pl0toc_log2-fase VALUE 'TEXTS' ##NO_TEXT.
    CONSTANTS gc_step_hu_create TYPE /vwk/pl0toc_log2-fase VALUE 'HU_CREATE' ##NO_TEXT.
    CONSTANTS gc_step_hu_link TYPE /vwk/pl0toc_log2-fase VALUE 'HU_LINK' ##NO_TEXT.
    CONSTANTS gc_step_pack TYPE /vwk/pl0toc_log2-fase VALUE 'PACK' ##NO_TEXT.
    CONSTANTS gc_step_to_create TYPE /vwk/pl0toc_log2-fase VALUE 'WM_CREATE' ##NO_TEXT.
    CONSTANTS gc_step_to_confirm TYPE /vwk/pl0toc_log2-fase VALUE 'WM_CONF' ##NO_TEXT.
    CONSTANTS gc_step_post TYPE /vwk/pl0toc_log2-fase VALUE 'POST' ##NO_TEXT.
*    CONSTANTS gc_step_relocation TYPE /vwk/pl0toc_log2-fase VALUE 'RELOC' ##NO_TEXT.
*    CONSTANTS gc_step_reloc_confirm TYPE /vwk/pl0toc_log2-fase VALUE 'RELOC_CONF' ##NO_TEXT.
    CONSTANTS gc_step_done TYPE /vwk/pl0toc_log2-fase VALUE 'DONE' ##NO_TEXT.


    CONSTANTS: gc_step_mard_skip      TYPE /vwk/pl0toc_log2-fase VALUE 'MARD_SKIP',
               gc_step_fict_skip      TYPE /vwk/pl0toc_even-step VALUE 'FICT_SKIP',
               gc_step_route_skip     TYPE /vwk/pl0toc_even-step VALUE 'ROUTE_SKIP',
               gc_step_neg_skip       TYPE /vwk/pl0toc_even-step VALUE 'NEG_SKIP',
               gc_pack_storage        TYPE lgort_d VALUE 'CON',
               gc_step_pack_storage   TYPE /vwk/pl0toc_log2-fase VALUE 'PACK_SLOC',
               gc_step_pack_picking   TYPE /vwk/pl0toc_log2-fase VALUE 'PACK_PICK',
               gc_receipt_unit_type   TYPE l03b_delit-letyp VALUE 'F56',
               gc_pack_position       TYPE lips-posnr VALUE '900000',
               gc_receipt_su_movement TYPE t333-bwlvs VALUE '998'.

    METHODS run
      IMPORTING
        !it_work_ids     TYPE tyt_work_ids
      RETURNING
        VALUE(rs_result) TYPE ty_result .

PRIVATE SECTION.

  TYPES:
    BEGIN OF ty_tablww,
      num_reg  TYPE /vwk/frz_dsl001-num_reg,
      posic    TYPE /vwk/frz_dsl003-posic,
      mod      TYPE /vwk/frz_dsl001-mod,
      tma      TYPE /vwk/frz_dsl001-tma,
      ww       TYPE /vwk/frz_dsl001-ww,
      tegue    TYPE /vwk/frz_dsl001-tegue,
      matnr_p  TYPE /vwk/frz_dsl001-matnr_p,
      fechini  TYPE /vwk/frz_dsl003-fechini,
      fechfin  TYPE /vwk/frz_dsl003-fechfin,
      alter    TYPE char11,
      matnr    TYPE /vwk/frz_dsl003-matnr,
      porc_uso TYPE /vwk/frz_dsl003-porc_uso,
      fvwu     TYPE /vwk/frz_dsl001-fvwu,
      finreg   TYPE /vwk/frz_dsl001-finreg,
    END OF ty_tablww .
  TYPES:
    BEGIN OF ty_alterna,
      matnr    TYPE /vwk/frz_dsl003-matnr,
      porc_uso TYPE /vwk/frz_dsl003-porc_uso,
    END OF ty_alterna .
  TYPES:
    BEGIN OF ty_tabeaf,
      tma      TYPE /vwk/frz_dsl001-tma,
      matnr_p  TYPE /vwk/frz_dsl001-matnr_p,
      alternas TYPE STANDARD TABLE OF ty_alterna WITH DEFAULT KEY,
    END OF ty_tabeaf .
  TYPES:
    BEGIN OF ty_besi_aleman,
      orden TYPE /vwk/pl0_orden,
      matnr TYPE matnr,
      menge TYPE /vwk/pl0_ed_mengebesi,
      tma   TYPE /vwk/pl0mm_tma,
    END OF ty_besi_aleman .
  TYPES:
    BEGIN OF ty_ord2,
      orden TYPE /vwk/pl0_orden,
    END OF ty_ord2 .
  TYPES:
    BEGIN OF ty_order_error,
      orden   TYPE /vwk/pl0_orden,
      message TYPE string,
    END OF ty_order_error .
  TYPES:
    tyt_tablww_tab  TYPE STANDARD TABLE OF ty_tablww .
  TYPES:
    tyt_tabeaf_tab   TYPE STANDARD TABLE OF ty_tabeaf .
  TYPES:
    tyt_master_index TYPE HASHED TABLE OF ty_tabeaf WITH UNIQUE KEY tma matnr_p .
  TYPES:
    tyt_order_range TYPE RANGE OF /vwk/pl0_orden .
  TYPES:
    tyt_orders      TYPE SORTED TABLE OF /vwk/pl0_orden WITH UNIQUE KEY table_line .
  TYPES:
    tyt_source_work TYPE STANDARD TABLE OF /vwk/pl0toc_work WITH DEFAULT KEY .
  TYPES:
*  types:
*    tyt_file_ids    TYPE STANDARD TABLE OF /vwk/pl0toc_file-file_id.
    tyt_order_errors TYPE HASHED TABLE OF ty_order_error WITH UNIQUE KEY orden .
  TYPES:
    BEGIN OF ty_plan_order,
      orden    TYPE /vwk/pl0_orden,
      tma      TYPE /vwk/pl0mm_tma,
      work_ids TYPE tyt_work_ids,
    END OF ty_plan_order .
  TYPES:
    tyt_plan_orders TYPE STANDARD TABLE OF ty_plan_order .
  TYPES:
    BEGIN OF ty_plan_priority,
      tma      TYPE /vwk/pl0mm_tma,
      matnr_p  TYPE matnr,
      matnr    TYPE matnr,
      posic    TYPE /vwk/frz_dsl003-posic,
      priority TYPE i,
    END OF ty_plan_priority .
  TYPES:
    tyt_plan_priorities TYPE STANDARD TABLE OF ty_plan_priority .
  TYPES:
    BEGIN OF ty_plan_position,
      file_id     TYPE /vwk/pl0toc_file-file_id,
      header_text TYPE string,
      item_text   TYPE string,
      phase       TYPE /vwk/pl0toc_work-phase,
      operation   TYPE c LENGTH 8,
      fictitious  TYPE abap_bool,
      orden       TYPE /vwk/pl0_orden,
      tma         TYPE /vwk/pl0mm_tma,
      work_ids    TYPE tyt_work_ids,
      matnr       TYPE matnr,
      matnr_p     TYPE matnr,
      menge       TYPE /vwk/pl0toc_fis-menge,
      meins       TYPE meins,
      lgnum       TYPE lqua-lgnum,
      lqnum       TYPE lqua-lqnum,
      lenum       TYPE lqua-lenum,
      lgtyp       TYPE lqua-lgtyp,
      lgpla       TYPE lqua-lgpla,
      lgber       TYPE /vwk/pl0wm_p_rel-lgber,
      lgort       TYPE lqua-lgort,
      werks       TYPE lqua-werks,
      kostl       TYPE kostl,
      bwart       TYPE bwart,
    END OF ty_plan_position .
  TYPES:
    tyt_plan_positions   TYPE STANDARD TABLE OF ty_plan_position WITH EMPTY KEY .
  TYPES:
    tyt_order_text_lines TYPE STANDARD TABLE OF string WITH EMPTY KEY .
  TYPES:
    BEGIN OF ty_grouped_position,
      posting          TYPE ty_plan_position,
      blocked          TYPE abap_bool,
      contributions    TYPE tyt_plan_positions,
      order_text_lines TYPE tyt_order_text_lines,
    END OF ty_grouped_position .
  TYPES:
    tyt_grouped_positions TYPE STANDARD TABLE OF ty_grouped_position WITH EMPTY KEY .
  TYPES:
    BEGIN OF ty_plan_issue,
      file_id      TYPE /vwk/pl0toc_file-file_id,
      phase        TYPE /vwk/pl0toc_work-phase,
      operation    TYPE c LENGTH 8,
      orden        TYPE /vwk/pl0_orden,
      work_ids     TYPE tyt_work_ids,
      warning_step TYPE /vwk/pl0toc_even-step,
      message      TYPE string,
    END OF ty_plan_issue .
  TYPES:
    tyt_plan_issues TYPE STANDARD TABLE OF ty_plan_issue WITH EMPTY KEY .
  TYPES:
    BEGIN OF ty_phase_plan,
      positions            TYPE tyt_plan_positions,
      grouped_positions    TYPE tyt_grouped_positions,
      issues               TYPE tyt_plan_issues,
      omissions            TYPE tyt_plan_issues,
      fictitious_omissions TYPE tyt_plan_issues,
    END OF ty_phase_plan .
  TYPES:
    BEGIN OF ty_plan_material,
      matnr TYPE matnr,
    END OF ty_plan_material .
  TYPES:
    tyt_plan_materials TYPE SORTED TABLE OF ty_plan_material WITH UNIQUE KEY matnr .
  TYPES:
    BEGIN OF ty_plan_mara,
      matnr TYPE mara-matnr,
      meins TYPE mara-meins,
    END OF ty_plan_mara .
  TYPES:
    tyt_plan_maras TYPE HASHED TABLE OF ty_plan_mara WITH UNIQUE KEY matnr .
  TYPES:
    BEGIN OF ty_plan_mard,
      matnr TYPE mard-matnr,
    END OF ty_plan_mard .
  TYPES:
    tyt_plan_mards TYPE HASHED TABLE OF ty_plan_mard WITH UNIQUE KEY matnr .
  TYPES:
    BEGIN OF ty_plan_parasum,
      matnr  TYPE /vwk/pl0tpp00001-matnr,
      secfab TYPE /vwk/pl0tpp00001-secfab,
      grulin TYPE /vwk/pl0tpp00001-grulin,
    END OF ty_plan_parasum .
  TYPES:
    tyt_plan_parasums TYPE STANDARD TABLE OF ty_plan_parasum .
  TYPES:
    BEGIN OF ty_plan_mapping,
      secfab TYPE /vwk/pl0wm_p_rel-secfab,
      grulin TYPE /vwk/pl0wm_p_rel-grulin,
      lgtyp  TYPE /vwk/pl0wm_p_rel-lgtyp,
      lgber  TYPE /vwk/pl0wm_p_rel-lgber,
    END OF ty_plan_mapping .
  TYPES:
    tyt_plan_mappings TYPE STANDARD TABLE OF ty_plan_mapping .
  TYPES:
    BEGIN OF ty_plan_route,
      matnr TYPE matnr,
      lgtyp TYPE lqua-lgtyp,
      lgber TYPE /vwk/pl0wm_p_rel-lgber,
    END OF ty_plan_route .
  TYPES:
    tyt_plan_routes TYPE SORTED TABLE OF ty_plan_route WITH UNIQUE KEY matnr lgtyp lgber .
  TYPES:
    BEGIN OF ty_plan_quant,
      lgnum TYPE lqua-lgnum,
      lqnum TYPE lqua-lqnum,
      matnr TYPE lqua-matnr,
      lgtyp TYPE lqua-lgtyp,
      lgpla TYPE lqua-lgpla,
      verme TYPE /vwk/pl0toc_fis-menge,
      meins TYPE lqua-meins,
      lenum TYPE lqua-lenum,
      lgort TYPE lqua-lgort,
      werks TYPE lqua-werks,
    END OF ty_plan_quant .
  TYPES:
    tyt_plan_quants TYPE SORTED TABLE OF ty_plan_quant WITH UNIQUE KEY lgnum lqnum .
  TYPES:
    tyt_plan_fis    TYPE STANDARD TABLE OF /vwk/pl0toc_fis  WITH DEFAULT KEY .
  TYPES:
    tyt_plan_desc   TYPE HASHED TABLE OF /vwk/pl0toc_desc WITH UNIQUE KEY orden .
  TYPES:
    BEGIN OF ty_phase_data,
      needs    TYPE tyt_plan_fis,
      previous TYPE tyt_plan_desc,
      mara     TYPE tyt_plan_maras,
      mard     TYPE tyt_plan_mards,
      excludes TYPE tyt_plan_materials,
      routes   TYPE tyt_plan_routes,
      quants   TYPE tyt_plan_quants,
    END OF ty_phase_data .
  TYPES:
    BEGIN OF ty_master_group,
      tma     TYPE /vwk/frz_dsl001-tma,
      matnr_p TYPE /vwk/frz_dsl001-matnr_p,
    END OF ty_master_group .
  TYPES:
    BEGIN OF ty_order_index,
      orden TYPE /vwk/pl0_orden,
      index TYPE i,
    END OF ty_order_index .
  TYPES:
    BEGIN OF ty_candidate,
      matnr    TYPE matnr,
      priority TYPE i,
    END OF ty_candidate .
  TYPES:
    BEGIN OF ty_choice,
      lgnum TYPE lqua-lgnum,
      lqnum TYPE lqua-lqnum,
      lgber TYPE /vwk/pl0wm_p_rel-lgber,
      lgpla TYPE lqua-lgpla,
      lenum TYPE lqua-lenum,
    END OF ty_choice .
  TYPES:
    BEGIN OF ty_priority_error,
      tma     TYPE /vwk/pl0mm_tma,
      matnr_p TYPE matnr,
      message TYPE string,
    END OF ty_priority_error .
  TYPES:
    tyt_priority_errors TYPE HASHED TABLE OF ty_priority_error WITH UNIQUE KEY tma matnr_p .
  TYPES:
    tyt_attempted_work TYPE HASHED TABLE OF /vwk/pl0toc_work WITH UNIQUE KEY origin_key .
  TYPES:
    BEGIN OF ty_delivery_mapping,
      group_index TYPE i,
      item        TYPE lips,
      hu          TYPE bapihukey-hu_exid,
    END OF ty_delivery_mapping .
  TYPES:
    tyt_delivery_mappings TYPE STANDARD TABLE OF ty_delivery_mapping  WITH EMPTY KEY .
  TYPES:
    BEGIN OF ty_execution,
      omissions          TYPE tyt_plan_issues,
      file               TYPE /vwk/pl0toc_file,
      phase              TYPE /vwk/pl0toc_work-phase,
      operation          TYPE /vwk/pl0toc_work-work_type,
      group_work         TYPE /vwk/pl0toc_work,
      claims             TYPE tyt_source_work,
      items              TYPE tyt_grouped_positions,
      mapping            TYPE tyt_delivery_mappings,
      delivery           TYPE vbeln_vl,
      material_document  TYPE bapi2017_gm_head_ret-mat_doc,
      document_year      TYPE bapi2017_gm_head_ret-doc_year,
      transfer_order     TYPE tanum,
      hu                 TYPE bapihukey-hu_exid,
      movement_committed TYPE abap_bool,
      step_committed     TYPE abap_bool,
      step               TYPE /vwk/pl0toc_work-last_ok_step,
      status             TYPE /vwk/pl0toc_work-work_status,
      messages           TYPE STANDARD TABLE OF bapiret2 WITH EMPTY KEY,
      error              TYPE string,
      fatal              TYPE abap_bool,
      claimed            TYPE abap_bool,
    END OF ty_execution .
  TYPES:
    ty_ids TYPE SORTED TABLE OF guid_16 WITH UNIQUE KEY table_line .
  TYPES:
    BEGIN OF ty_read_error,
      id      TYPE guid_16,
      message TYPE string,
    END OF ty_read_error .
  TYPES:
    BEGIN OF ty_item_index,
      file_id          TYPE /vwk/pl0toc_file-file_id,
      phase            TYPE /vwk/pl0toc_work-phase,
      operation        TYPE c LENGTH 8,
      matnr            TYPE matnr,
      werks            TYPE werks_d,
      lgort            TYPE lgort_d,
      meins            TYPE meins,
      bwart            TYPE bwart,
      kostl            TYPE kostl,
      destination_type TYPE lqua-lgtyp,
      destination_bin  TYPE lqua-lgpla,
      index            TYPE i,
    END OF ty_item_index .
  TYPES:
    BEGIN OF ty_order_quantity,
      orden TYPE /vwk/pl0_orden,
      menge TYPE /vwk/pl0toc_fis-menge,
    END OF ty_order_quantity .
  TYPES:
*  types:
*    tyt_ot_confirmations TYPE STANDARD TABLE OF ltap_conf .
    BEGIN OF ty_origin,
      origin_key TYPE /vwk/pl0toc_work-origin_key,
    END OF ty_origin .
  TYPES:
    BEGIN OF ty_outcome,
      orden     TYPE /vwk/pl0_orden,
      operation TYPE /vwk/pl0toc_work-work_type,
      status    TYPE /vwk/pl0toc_work-work_status,
      message   TYPE string,
    END OF ty_outcome .
  TYPES:
    BEGIN OF ty_receipt_key,
      matnr    TYPE lips-matnr,
      werks    TYPE lips-werks,
      lgort    TYPE lips-lgort,
      meins    TYPE lips-meins,
      quantity TYPE /vwk/pl0toc_fis-menge,
    END OF ty_receipt_key .
  TYPES:
    BEGIN OF ty_source_request,
      posnr    TYPE l03b_delit-posnr,
      altme    TYPE l03b_delit-altme,
      vltyp    TYPE l03b_delit-vltyp,
      vlpla    TYPE l03b_delit-vlpla,
      vlenr    TYPE l03b_delit-vlenr,
      lqnum    TYPE lqua-lqnum,
      quantity TYPE decfloat34,
    END OF ty_source_request .
  TYPES:
    BEGIN OF ty_su_destination,
      lenum TYPE lein-lenum,
      nlpla TYPE ltap-nlpla,
    END OF ty_su_destination .
  TYPES: BEGIN OF ty_ready_item,
           posnr TYPE lips-posnr,
           lvsta TYPE lips-lvsta,
           kosta TYPE lips-kosta,
         END OF ty_ready_item,
         BEGIN OF ty_existing_201,
           mblnr TYPE matdoc-mblnr,
           mjahr TYPE matdoc-mjahr,
         END OF ty_existing_201.

  DATA gt_source_work TYPE tyt_source_work .
*  data GT_FILES type TYT_FILE_IDS .
  DATA gt_tablww TYPE tyt_tablww_tab .
  DATA gt_errores TYPE tyt_tablww_tab .
  DATA gt_tabeaf TYPE tyt_tabeaf_tab .
  DATA gt_tabww_final TYPE tyt_master_index .
  DATA gt_ordenes_procesar TYPE tyt_order_range .
  DATA gt_prepared_orders TYPE tyt_orders .
  DATA gs_besi_de TYPE ty_besi_aleman .
  DATA gs_result TYPE ty_result .
  DATA gv_file_error TYPE string .
  DATA gt_order_errors TYPE tyt_order_errors .
  DATA gv_master_attempted TYPE abap_bool .
  DATA gv_master_error TYPE string .
  DATA gv_chunk_loaded TYPE abap_bool .
  DATA gv_chunk_size TYPE i .
  DATA gv_chunk_error TYPE string .
  DATA gt_failed_preparation TYPE tyt_orders .
  DATA gt_ready_preparation TYPE tyt_orders .
  DATA gt_prioridades TYPE tyt_plan_priorities .
  DATA gt_errores_prioridad TYPE tyt_priority_errors .
  DATA gt_attempted_work TYPE tyt_attempted_work .
  DATA gv_execution_run TYPE guid_16 .
  DATA gv_header_text_id TYPE thead-tdid .
  DATA gv_item_text_id TYPE thead-tdid .

  METHODS _cargar_trabajos
    IMPORTING
      !it_work_ids TYPE tyt_work_ids .
  METHODS _preparar_fis .
  METHODS _leer_validar_alternativas .
  METHODS _agrupar_alternativas .
  METHODS _normalizar_alternativas .
  METHODS _enviar_mail .
  METHODS _calcular_fis .
  METHODS _validar_grupo_alternativas
    IMPORTING
      !it_group TYPE tyt_tablww_tab .
  METHODS _normalizar_grupo_alternativas
    IMPORTING
      !is_group TYPE ty_tabeaf .
  METHODS _planificar_fase
    IMPORTING
      !is_file        TYPE /vwk/pl0toc_file
      !iv_phase       TYPE /vwk/pl0toc_work-phase
      !it_source_work TYPE tyt_source_work
    RETURNING
      VALUE(rs_plan)  TYPE ty_phase_plan .
  METHODS _cargar_datos_fase
    IMPORTING
      !it_orders     TYPE tyt_plan_orders
    RETURNING
      VALUE(rs_data) TYPE ty_phase_data .
  METHODS _asignar_stock
    IMPORTING
      !is_file  TYPE /vwk/pl0toc_file
      !iv_phase TYPE /vwk/pl0toc_work-phase
      !is_order TYPE ty_plan_order
    CHANGING
      !cs_data  TYPE ty_phase_data
      !cs_plan  TYPE ty_phase_plan .
  METHODS _planificar_ficticios
    IMPORTING
      !is_file  TYPE /vwk/pl0toc_file
      !iv_phase TYPE /vwk/pl0toc_work-phase
      !is_order TYPE ty_plan_order
    CHANGING
      !cs_data  TYPE ty_phase_data
      !cs_plan  TYPE ty_phase_plan .
  METHODS _agrupar_posiciones
    CHANGING
      !cs_plan TYPE ty_phase_plan .
  METHODS _reservar_operacion
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _registrar_resultado
    IMPORTING
      !iv_started   TYPE abap_bool DEFAULT abap_false
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _crear_movimiento
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _guardar_textos
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _procesar_logistica
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _preparar_hus
    EXPORTING
      !et_venum     TYPE hum_venum_t
    CHANGING
      !cs_execution TYPE ty_execution .
*    exporting
*      !EV_RELOCATE type ABAP_BOOL
*      !CT_CONFIRMATION type TYT_OT_CONFIRMATIONS
  METHODS _procesar_ot_entrega
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _mover_alta
    CHANGING
      !cs_execution TYPE ty_execution .
  METHODS _contabilizar_entrega
    IMPORTING
      !it_venum     TYPE hum_venum_t
    CHANGING
      !cs_execution TYPE ty_execution .
*  methods _REUBICAR_HUS
*    changing
*      !CT_CONFIRMATION type TYT_OT_CONFIRMATIONS
*      !CS_EXECUTION type TY_EXECUTION .
  METHODS _ejecutar_flujo .
    
  METHOD run.
    DATA: lv_total_start TYPE timestampl,
          lv_load_start  TYPE timestampl,
          lv_file_start  TYPE timestampl,
          lv_time_end    TYPE timestampl,
          lv_seconds     TYPE p LENGTH 16 DECIMALS 7,
          lv_work_count  TYPE i,
          lt_file_work   TYPE tyt_source_work,
          lt_seen_orders TYPE tyt_orders.

    GET TIME STAMP FIELD lv_total_start.

    " Reiniciar el estado de la instancia para no arrastrar trabajos, resultados ni
    " datos maestros de una llamada anterior
    REFRESH: gt_source_work, gt_tablww, gt_errores, gt_tabeaf, gt_tabww_final,
    gt_ordenes_procesar, gt_prepared_orders, gt_failed_preparation, gt_ready_preparation,
    gt_order_errors, gt_prioridades, gt_errores_prioridad, gt_attempted_work.
    CLEAR: gs_result, gs_besi_de, gv_file_error, gv_master_attempted, gv_master_error, gv_execution_run,
    gv_header_text_id, gv_item_text_id, gv_chunk_loaded, gv_chunk_size, gv_chunk_error.

    GET TIME STAMP FIELD lv_load_start.

    " El report entrega los WORK_ID que devolvió el lector FIS
    " Cargar sus trabajos pendientes de /VWK/PL0TOC_WORK y validar su procedencia en /VWK/PL0TOC_FILE
    " Sólo los aceptados pasan a gt_source_work; los rechazados quedan en el resultado
    me->_cargar_trabajos( it_work_ids ).

    GET TIME STAMP FIELD lv_time_end.
    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_load_start ).
    lv_work_count = lines( gt_source_work ).
    WRITE: / 'OC_FIS CARGA_TRABAJOS', 'TRABAJOS', lv_work_count, 'SEGUNDOS', lv_seconds.

    " Agrupar los trabajos aceptados por FILE_ID para preparar juntos los de un mismo fichero
    " El bucle exterior entra una vez por fichero, no una vez por orden
    LOOP AT gt_source_work INTO DATA(ls_group_source)
    GROUP BY ls_group_source-file_id INTO DATA(lv_file_id).
      GET TIME STAMP FIELD lv_file_start.

      " El orden de los ficheros es el de la entrada, no el de sus UUID aleatorios
      " Limpiar las órdenes, los resultados y los errores del fichero anterior
      " Conservar el maestro común para reutilizarlo
      REFRESH: gt_ordenes_procesar, gt_prepared_orders, lt_file_work, gt_order_errors.
      CLEAR: gs_besi_de, gv_file_error.

      " Copiar a lt_file_work sólo los trabajos del FILE_ID actual, de todas sus fases,
      " para poder ordenar este fichero por línea sin tocar los demás
      LOOP AT GROUP lv_file_id INTO DATA(ls_source).
        APPEND ls_source TO lt_file_work.
      ENDLOOP.

      SORT lt_file_work BY line_from work_id.

      lv_work_count = lines( lt_file_work ).
      REFRESH: lt_seen_orders.

      " Reconstruir el rango gt_ordenes_procesar que el lector original rellenaba
      " para el cálculo BESI. Usar sólo los trabajos de fase FIS, aquellos distintos a R, M u L
      "y añadir cada orden una vez, aunque aparezca en varias líneas del mismo fichero.
      LOOP AT lt_file_work INTO ls_source WHERE phase = gc_phase_fis.
        INSERT ls_source-orden INTO TABLE lt_seen_orders.
        IF sy-subrc = 0.
          APPEND VALUE #( sign = 'I' option = 'EQ' low = ls_source-orden ) TO gt_ordenes_procesar.
        ENDIF.
        CLEAR:ls_source.
      ENDLOOP.

      " Sin órdenes FIS no hay cálculo que preparar para este fichero. Registrar
      " SIN_CALCULO y continuar con el siguiente; esto no confirma una descarga.
      IF gt_ordenes_procesar IS INITIAL.

        GET TIME STAMP FIELD lv_time_end.
        lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_file_start ).
        WRITE: / 'OC_FIS FICHERO', lv_file_id, 'SIN_CALCULO', 'TRABAJOS', lv_work_count, 'SEGUNDOS', lv_seconds.
        CONTINUE.
      ENDIF.

      TRY.
          " Reutilizar el maestro común y calcular con el rango de órdenes de este fichero.
          me->_preparar_fis( ).

        CATCH cx_root INTO DATA(lx_preparation).
          gv_file_error = lx_preparation->get_text( ).
          " Los lotes ya confirmados se conservan; sólo se revierte la LUW actual
          ROLLBACK WORK.
      ENDTRY.

      " Devolver el resultado por WORK_ID FIS, aunque el cálculo use órdenes
      " únicas. Si falla una orden, su mensaje prevalece sobre el del fichero

      LOOP AT lt_file_work INTO ls_source WHERE phase = gc_phase_fis.
        IF line_exists( gt_prepared_orders[ table_line = ls_source-orden ] ).
          APPEND ls_source-work_id TO gs_result-prepared_work_ids.

        ELSE.
          APPEND ls_source-work_id TO gs_result-failed_work_ids.

          IF gv_file_error IS INITIAL.
            gv_file_error = |NO BESI OR existing FIS DATA FOR ORDER { ls_source-orden }|.
          ENDIF.

          APPEND VALUE #(
            work_id = ls_source-work_id
            message = gv_file_error )
            TO gs_result-issues.
        ENDIF.
        CLEAR:ls_source.
      ENDLOOP.

      GET TIME STAMP FIELD lv_time_end.
      lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_file_start ).
      WRITE: / 'OC_FIS FICHERO', lv_file_id, 'TRABAJOS', lv_work_count, 'SEGUNDOS', lv_seconds, 'ERROR', gv_file_error.
    ENDLOOP.

    " Ningún WORK cambia a terminado: cálculo preparado no significa logística completa
    gs_result-preparation_done = xsdbool( gs_result-failed_work_ids IS INITIAL ).

    " Flujo entero de altas y bajas
    me->_ejecutar_flujo( ).

    rs_result = gs_result.

    GET TIME STAMP FIELD lv_time_end.
    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_total_start ).
    lv_work_count = lines( gt_source_work ).
    WRITE: / 'OC_FIS TOTAL_RUN', 'TRABAJOS', lv_work_count, 'SEGUNDOS', lv_seconds.
  ENDMETHOD.
  
  METHOD _cargar_trabajos.
    " Recibe los WORK_ID del lector y recupera lo ya guardado

    DATA: lt_requested_ids  TYPE ty_ids,
          lt_file_ids       TYPE ty_ids,
          lt_seen           TYPE ty_ids,
          lt_work_batch_ids TYPE ty_ids,
          lt_file_batch_ids TYPE ty_ids,
          lt_batch_work     TYPE STANDARD TABLE OF /vwk/pl0toc_work WITH EMPTY KEY,
          lt_batch_files    TYPE STANDARD TABLE OF /vwk/pl0toc_file WITH EMPTY KEY,
          lt_work           TYPE HASHED TABLE OF /vwk/pl0toc_work WITH UNIQUE KEY work_id,
          lt_files          TYPE HASHED TABLE OF /vwk/pl0toc_file WITH UNIQUE KEY file_id,
          lt_work_errors    TYPE HASHED TABLE OF ty_read_error WITH UNIQUE KEY id,
          lt_file_errors    TYPE HASHED TABLE OF ty_read_error WITH UNIQUE KEY id,
          lv_message        TYPE string.

    " Preparar las claves de consulta: copiar a lt_requested_ids sólo los WORK_ID
    " no vacíos y sin duplicados. Aquí se copian identificadores, no filas de WORK;
    " la validez de cada trabajo se comprueba después de leerlo.
    LOOP AT it_work_ids INTO DATA(lv_work_id) WHERE table_line IS NOT INITIAL.
      INSERT lv_work_id INTO TABLE lt_requested_ids.
    ENDLOOP.

    " Acumular los WORK_ID en lt_work_batch_ids
    " Consultar /VWK/PL0TOC_WORK sólo al completar el lote (De 1000 en 1000) o llegar al último ID
    LOOP AT lt_requested_ids INTO DATA(lv_requested_id).

      DATA(lv_id_index) = sy-tabix.
      INSERT lv_requested_id INTO TABLE lt_work_batch_ids.

      IF lines( lt_work_batch_ids ) < gc_default_chunk AND lv_id_index < lines( lt_requested_ids ).
        CONTINUE.
      ENDIF.
      REFRESH: lt_batch_work.

      TRY.
          SELECT * FROM /vwk/pl0toc_work
          FOR ALL ENTRIES IN @lt_work_batch_ids
          WHERE work_id = @lt_work_batch_ids-table_line
          INTO TABLE @lt_batch_work.

          " Indexar las filas recuperadas por WORK_ID y reunir sus FILE_ID únicos
          LOOP AT lt_batch_work INTO DATA(ls_loaded_work).
            INSERT ls_loaded_work INTO TABLE lt_work.
            INSERT ls_loaded_work-file_id INTO TABLE lt_file_ids.
          ENDLOOP.

        CATCH cx_root INTO DATA(lx_source).
          " No se reintenta fila por fila, el error afecta sólo a este lote de consulta
          LOOP AT lt_work_batch_ids INTO DATA(lv_failed_id).
            INSERT VALUE #(
            id = lv_failed_id
            message = lx_source->get_text( ) )
            INTO TABLE lt_work_errors.
          ENDLOOP.
      ENDTRY.
      " Vaciar las claves consultadas para que el siguiente lote no vuelva a leerlas
      REFRESH: lt_work_batch_ids.
    ENDLOOP.

    " Agrupar los FILE_ID referenciados en lt_file_batch_ids y leer por lotes /VWK/PL0TOC_FILE
    " Guardar las cabeceras por FILE_ID en lt_files para validar
    " de qué fichero viene cada trabajo, sin abrir el archivo físico.
    LOOP AT lt_file_ids INTO DATA(lv_referenced_id).
      lv_id_index = sy-tabix.

      INSERT lv_referenced_id INTO TABLE lt_file_batch_ids.

      IF lines( lt_file_batch_ids ) < gc_default_chunk AND lv_id_index < lines( lt_file_ids ).
        CONTINUE.
      ENDIF.
      REFRESH lt_batch_files.

      TRY.
          SELECT * FROM /vwk/pl0toc_file
          FOR ALL ENTRIES IN @lt_file_batch_ids
          WHERE file_id = @lt_file_batch_ids-table_line
          INTO TABLE @lt_batch_files.

          INSERT LINES OF lt_batch_files INTO TABLE lt_files.

        CATCH cx_root INTO DATA(lx_file).
          " Asociar el error a cada FILE_ID del lote para informarlo en sus trabajos
          LOOP AT lt_file_batch_ids INTO lv_failed_id.
            INSERT VALUE #(
            id = lv_failed_id
            message = lx_file->get_text( ) )
            INTO TABLE lt_file_errors.
          ENDLOOP.
      ENDTRY.
      REFRESH: lt_file_batch_ids.
    ENDLOOP.

    " Se reconstruye el orden de entrada; el orden SQL/UUID nunca decide el de los ficheros
    " Revisar cada WORK_ID una sola vez en el orden recibido. Recuperar en memoria
    " el trabajo, su cabecera y cualquier error de lectura, sin nuevas consultas
    LOOP AT it_work_ids INTO lv_work_id.
      INSERT lv_work_id INTO TABLE lt_seen.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.

      CLEAR:lv_message.

      READ TABLE lt_work INTO DATA(ls_work) WITH TABLE KEY work_id = lv_work_id.
      DATA(lv_work_subrc) = sy-subrc.

      READ TABLE lt_files INTO DATA(ls_file) WITH TABLE KEY file_id = ls_work-file_id.
      DATA(lv_file_subrc) = sy-subrc.

      READ TABLE lt_work_errors ASSIGNING FIELD-SYMBOL(<ls_work_error>) WITH TABLE KEY id = lv_work_id.
      IF sy-subrc = 0.
        lv_message = <ls_work_error>-message.

      ELSE.
        READ TABLE lt_file_errors ASSIGNING FIELD-SYMBOL(<ls_file_error>) WITH TABLE KEY id = ls_work-file_id.
        IF sy-subrc = 0.
          lv_message = <ls_file_error>-message.
        ENDIF.
      ENDIF.

      " Admitir sólo trabajos de origen FIS pendientes y con orden, TMA, línea
      " y fase reconocida, cuyo fichero FIS exista y no esté bloqueado.
      " Registrar los rechazos y seguir con los demás IDs.
      IF lv_message IS NOT INITIAL OR lv_work_id IS INITIAL
        OR lv_work_subrc <> 0 OR lv_file_subrc <> 0
        OR ls_work-work_id <> lv_work_id OR ls_file-file_id <> ls_work-file_id
        OR ls_work-work_role <> gc_source_role OR ls_work-work_type <> gc_work_type
        OR ls_work-work_status <> gc_pending OR ls_file-file_type <> gc_file_fis
        OR ls_file-process_status = gc_file_blocked OR ls_work-orden IS INITIAL
        OR ls_work-tma IS INITIAL OR ls_work-line_from < 1
        OR ( ls_work-phase <> gc_phase_fis AND ls_work-phase <> gc_phase_lin
          AND ls_work-phase <> gc_phase_cha AND ls_work-phase <> gc_phase_pin
          AND ls_work-phase <> gc_phase_mon ).

        APPEND lv_work_id TO gs_result-failed_work_ids.

        " Una procedencia resuelta pero rechazada impide cerrar ese fichero como correcto.
        IF ls_work-file_id IS NOT INITIAL
        AND NOT line_exists( gs_result-failed_file_ids[ table_line = ls_work-file_id ] ).

          APPEND ls_work-file_id TO gs_result-failed_file_ids.
        ENDIF.

        IF lv_message IS INITIAL.
          lv_message = 'Source WORK is missing, blocked, already processed or outside FIS intake'.
        ENDIF.

        APPEND VALUE #( work_id = lv_work_id
          message = lv_message )
          TO gs_result-issues.
        CONTINUE.
      ENDIF.

      " Entregar la fila completa al RUN para agruparla por FILE_ID
      APPEND ls_work TO gt_source_work.
      APPEND lv_work_id TO gs_result-pending_work_ids.
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _preparar_fis.
    " Referencia: RUN -> PROC_FIS_2 y sus llamadas
    " leer y validar alternativas -> agrupar -> normalizar -> enviar el informe -> calcular FIS
    " Objetivo: compartir el maestro del RUN y calcular cada fichero por separado
    DATA: lv_step       TYPE string,
          lv_step_error TYPE string,
          lv_step_start TYPE timestampl,
          lv_step_end   TYPE timestampl,
          lv_seconds    TYPE p LENGTH 16 DECIMALS 7.

    TRY.

        IF gv_master_attempted = abap_false.
          gv_master_attempted = abap_true.
          lv_step = 'LEER_VALIDAR_ALTERNATIVAS'.
          GET TIME STAMP FIELD lv_step_start.

          "_fm497_2
          me->_leer_validar_alternativas( ).

          GET TIME STAMP FIELD lv_step_end.
          lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
          WRITE: / 'OC_FIS ETAPA', lv_step, 'SEGUNDOS', lv_seconds.

          lv_step = 'AGRUPAR_ALTERNATIVAS'.
          GET TIME STAMP FIELD lv_step_start.

          "_fm498_2
          me->_agrupar_alternativas( ).

          GET TIME STAMP FIELD lv_step_end.
          lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
          WRITE: / 'OC_FIS ETAPA', lv_step, 'SEGUNDOS', lv_seconds.

          lv_step = 'NORMALIZAR_ALTERNATIVAS'.
          GET TIME STAMP FIELD lv_step_start.

          "_fm499_2
          me->_normalizar_alternativas( ).

          GET TIME STAMP FIELD lv_step_end.
          lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
          WRITE: / 'OC_FIS ETAPA', lv_step, 'SEGUNDOS', lv_seconds, 'ERROR', gv_file_error.
          IF gv_file_error IS NOT INITIAL.
            RETURN.
          ENDIF.

          lv_step = 'ENVIAR_MAIL'.
          GET TIME STAMP FIELD lv_step_start.

          "_fm496_2( ).
          me->_enviar_mail( ).

          GET TIME STAMP FIELD lv_step_end.
          lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
          WRITE: / 'OC_FIS ETAPA', lv_step, 'SEGUNDOS', lv_seconds.

        ENDIF.

        lv_step = 'CALCULAR_FIS'.
        GET TIME STAMP FIELD lv_step_start.

        " _bfm162_2( abap_true )
        me->_calcular_fis( ).

        GET TIME STAMP FIELD lv_step_end.
        lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
        WRITE: / 'OC_FIS ETAPA', lv_step, 'SEGUNDOS', lv_seconds, 'ERROR', gv_file_error.

      CATCH cx_root INTO DATA(lx_step).
        GET TIME STAMP FIELD lv_step_end.
        lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_step_end tstmp2 = lv_step_start ).
        lv_step_error = lx_step->get_text( ).
        WRITE: / 'OC_FIS ETAPA', lv_step, 'ERROR', lv_step_error, 'SEGUNDOS', lv_seconds.
    ENDTRY.
  ENDMETHOD.
  
  METHOD _leer_validar_alternativas.
    " Referencia: _FM497_2, lectura y validación de grupos NUM_REG
    " Maestro original: cada NUM_REG debe aportar exactamente el cien por ciento.

    DATA:
      lv_porc_sum TYPE i,
      lt_group    TYPE tyt_tablww_tab,
      lt_tabsap   TYPE tyt_tablww_tab,
      lv_num_reg TYPE /vwk/frz_dsl001-num_reg.

    SELECT p~num_reg, c~posic, p~mod, p~tma, p~ww, p~tegue,
    p~matnr_p, c~matnr, c~porc_uso, c~fechini, c~fechfin, p~fvwu, p~finreg
    FROM /vwk/frz_dsl001 AS p
    INNER JOIN /vwk/frz_dsl003 AS c ON c~num_reg = p~num_reg
    WHERE p~ww <> '**'
    INTO CORRESPONDING FIELDS OF TABLE @lt_tabsap.

    SORT lt_tabsap BY num_reg posic.

    LOOP AT lt_tabsap INTO DATA(ls_tabsap)
    GROUP BY ls_tabsap-num_reg INTO lv_num_reg.
      REFRESH: lt_group.

      lv_porc_sum = 0.
      LOOP AT GROUP lv_num_reg INTO data(ls_group).
        APPEND ls_group TO lt_group.
        lv_porc_sum = lv_porc_sum + ls_group-porc_uso.
      ENDLOOP.

      IF lv_porc_sum = 100.
        APPEND LINES OF lt_group TO gt_tablww.

      ELSE.
        APPEND LINES OF lt_group TO gt_errores.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _agrupar_alternativas.
    " Referencia: _FM498_2, agrupación por TMA y principal
    " Agrupación original por TMA y material principal, antes de normalizar alternativas

    DATA: lt_group TYPE tyt_tablww_tab,
          ls_key   TYPE ty_master_group.

    SORT gt_tablww BY tma matnr_p matnr mod.

    LOOP AT gt_tablww INTO DATA(ls_ww)
        GROUP BY ( tma = ls_ww-tma matnr_p = ls_ww-matnr_p ) INTO ls_key.
      REFRESH: lt_group.

      LOOP AT GROUP ls_key INTO data(ls_member).
        APPEND ls_member TO lt_group.
      ENDLOOP.

      me->_validar_grupo_alternativas( it_group = lt_group ).
    ENDLOOP.

  ENDMETHOD.
  
  METHOD _normalizar_alternativas.
    " Referencia: _FM499_2, consolidación de los grupos normalizados
    " Mantener el segundo agrupamiento original y su normalización, sin nuevo reparto
    " _agrupar_alternativas ya emite exactamente una fila por TMA y principal

    SORT gt_tabeaf BY tma matnr_p.
    LOOP AT gt_tabeaf INTO DATA(ls_tefa).

      me->_normalizar_grupo_alternativas( is_group = ls_tefa ).
      IF gv_file_error IS NOT INITIAL.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _enviar_mail.
    " Referencia: _FM496_2, notificación de errores del maestro
    " Notificación original; su fallo no cambia el cálculo funcional posterior

    DATA: lv_address   TYPE bcs_address,
          lv_recipient TYPE /vwk/pl0toc_cons-valor.

    SELECT SINGLE valor FROM /vwk/pl0toc_cons
    WHERE ampliacion = @gc_ampliacion AND campo = @gc_email_field
    INTO @lv_recipient.

    IF lv_recipient IS INITIAL.
      APPEND 'EMAIL_ERRORES is not configured; no notification was sent'
      TO gs_result-notification_warnings.
      RETURN.
    ENDIF.

    lv_address = lv_recipient.
    TRY.

        DATA(lo_message) = NEW cl_bcs_message( ).
        lo_message->set_subject( 'OC FIS preparation errors' ).
        lo_message->set_main_doc( iv_contents_txt = 'Alternative-master validation results attached.' ).
        lo_message->add_recipient( lv_address ).

        DATA lo_table TYPE REF TO cl_salv_table.
        cl_salv_table=>factory(
        IMPORTING
          r_salv_table = lo_table
          CHANGING
            t_table = gt_errores ).
        DATA(lv_attachment) = lo_table->to_xml( if_salv_bs_xml=>c_type_xlsx ).
        lo_message->add_attachment(
        iv_doctype = 'EXT'
        iv_filename = 'Report_Errores.xlsx'
        iv_contents_bin = lv_attachment ).
        lo_message->send( ).

      CATCH cx_root INTO DATA(lx_mail).
        APPEND lx_mail->get_text( ) TO gs_result-notification_warnings.
    ENDTRY.
  ENDMETHOD.
  
  METHOD _calcular_fis.
    " Referencia: _BFM162_2( abap_true ), cálculo y persistencia por lotes
    DATA: lv_matnr_int         TYPE /vwk/frz_dsl001-matnr_p,
          lv_entero            TYPE i,
          lv_total_asig        TYPE i,
          lv_exact             TYPE /vwk/pl0_ed_mengebesi,
          lt_besi_result       TYPE TABLE OF /vwk/pl0toc_fis,
          ls_besi_result       TYPE /vwk/pl0toc_fis,
          lt_besi              TYPE TABLE OF /vwk/pl0toc_besi,
          lt_ordenes_excluir   TYPE TABLE OF ty_ord2,
          lt_calculated_orders TYPE tyt_orders,
          lt_conflict_orders   TYPE tyt_orders,
          lt_destinations      TYPE HASHED TABLE OF /vwk/pl0toc_fis WITH UNIQUE KEY orden matnr,
          lv_chunk_text        TYPE string,
          lv_int_menge         LIKE gs_besi_de-menge,
          lv_has_dec           TYPE abap_bool,
          lv_lines             TYPE i,
          lv_lines_tot         TYPE i,
          lt_ordenes_procesar  TYPE tyt_order_range.

    IF gt_ordenes_procesar IS INITIAL.
      RETURN.
    ENDIF.

    lv_lines_tot = lines( gt_ordenes_procesar ).

    IF gv_chunk_loaded = abap_false.

      gv_chunk_loaded = abap_true.
      gv_chunk_size = gc_default_chunk.

      TRY.
          SELECT SINGLE valor FROM /vwk/pl0toc_cons
          WHERE ampliacion = @gc_ampliacion AND campo = @gc_chunk_field
          INTO @DATA(lv_valor).

          IF sy-subrc = 0.
            lv_chunk_text = condense( CONV string( lv_valor ) ).

            IF lv_chunk_text IS INITIAL OR lv_chunk_text CN '0123456789'.
              gv_chunk_error = 'NUM_REGS_ITER must be a positive integer'.

            ELSE.
              gv_chunk_size = lv_chunk_text.
            ENDIF.
          ENDIF.

          IF gv_chunk_size < 1.
            gv_chunk_error = 'NUM_REGS_ITER must be a positive integer'.
          ENDIF.

        CATCH cx_root INTO DATA(lx_config).
          gv_chunk_error = lx_config->get_text( ).
      ENDTRY.
    ENDIF.

    IF gv_chunk_error IS NOT INITIAL.
      gv_file_error = gv_chunk_error.
      RETURN.
    ENDIF.

    LOOP AT gt_ordenes_procesar INTO DATA(ls_ordenes_procesar).
      ADD 1 TO lv_lines.

      IF lv_lines MOD gv_chunk_size = 0 OR lv_lines = lv_lines_tot.
        APPEND ls_ordenes_procesar TO lt_ordenes_procesar.

        REFRESH lt_ordenes_excluir.

        SELECT orden FROM /vwk/pl0toc_fis
        FOR ALL ENTRIES IN @lt_ordenes_procesar
        WHERE orden = @lt_ordenes_procesar-low
        INTO CORRESPONDING FIELDS OF TABLE @lt_ordenes_excluir.

        LOOP AT lt_ordenes_excluir INTO DATA(ls_existing_order).
          INSERT ls_existing_order-orden INTO TABLE gt_prepared_orders.
        ENDLOOP.

        LOOP AT lt_ordenes_procesar ASSIGNING FIELD-SYMBOL(<ls_requested_order>).

          IF line_exists( gt_prepared_orders[ table_line = <ls_requested_order>-low ] ).
            DELETE lt_ordenes_procesar.
          ENDIF.
        ENDLOOP.

        IF lt_ordenes_procesar IS INITIAL.
          CONTINUE.
        ENDIF.

        REFRESH: lt_besi, lt_besi_result, lt_calculated_orders,
        lt_destinations, lt_conflict_orders.

        SELECT * FROM /vwk/pl0toc_besi
        FOR ALL ENTRIES IN @lt_ordenes_procesar
        WHERE orden = @lt_ordenes_procesar-low INTO TABLE @lt_besi.

        LOOP AT lt_besi INTO DATA(ls_besi).
          CLEAR gs_besi_de.

          gs_besi_de = VALUE #(
          orden = ls_besi-orden
          matnr = ls_besi-matnr
          menge = ls_besi-menge
          tma = ls_besi-tma ).

          INSERT gs_besi_de-orden INTO TABLE lt_calculated_orders.

          CALL FUNCTION 'CONVERSION_EXIT_MATN1_INPUT'
            EXPORTING
              input  = gs_besi_de-matnr
            IMPORTING
              output = lv_matnr_int.

          READ TABLE gt_tabww_final INTO DATA(ls_altas)
          WITH KEY tma = gs_besi_de-tma matnr_p = lv_matnr_int.

          IF sy-subrc = 0.
            DELETE ls_altas-alternas WHERE porc_uso = 0.
          ELSE.
            CLEAR ls_altas.
          ENDIF.

          IF ls_altas-alternas IS NOT INITIAL.

            lv_int_menge = trunc( gs_besi_de-menge ).
            lv_has_dec = xsdbool( gs_besi_de-menge <> lv_int_menge ).

            IF lv_has_dec = abap_true.

              LOOP AT ls_altas-alternas INTO DATA(ls_alter).
                CLEAR ls_besi_result.

                ls_besi_result = VALUE #(
                orden = gs_besi_de-orden
                matnr = ls_alter-matnr
                matnr_p = gs_besi_de-matnr
                tma = gs_besi_de-tma
                menge = ( gs_besi_de-menge * ls_alter-porc_uso ) / 100 ).

                IF ls_besi_result-menge <> 0.
                  APPEND ls_besi_result TO lt_besi_result.
                ENDIF.
              ENDLOOP.

            ELSE.

              CLEAR lv_total_asig.
              SORT ls_altas-alternas DESCENDING.

              LOOP AT ls_altas-alternas INTO DATA(ls_alt_fix).

                CLEAR ls_besi_result.
                lv_exact = ( gs_besi_de-menge * ls_alt_fix-porc_uso ) / 100.
                lv_entero = trunc( lv_exact ).

                ls_besi_result = VALUE #(
                orden = gs_besi_de-orden
                matnr = ls_alt_fix-matnr
                matnr_p = gs_besi_de-matnr
                tma = gs_besi_de-tma
                menge = lv_entero ).

                lv_total_asig += ls_besi_result-menge.

                IF ls_besi_result-menge <> 0.
                  APPEND ls_besi_result TO lt_besi_result.
                ENDIF.
              ENDLOOP.

              IF gs_besi_de-menge - lv_total_asig > 0.

                ls_besi_result-menge += ( gs_besi_de-menge - lv_total_asig ).

                READ TABLE lt_besi_result TRANSPORTING NO FIELDS
                WITH KEY orden = ls_besi_result-orden matnr = ls_besi_result-matnr
                matnr_p = ls_besi_result-matnr_p tma = ls_besi_result-tma.

                IF sy-subrc = 0.
                  DATA(lv_tabix_mod) = sy-tabix.
                  MODIFY lt_besi_result FROM ls_besi_result INDEX lv_tabix_mod.

                ELSE.
                  APPEND ls_besi_result TO lt_besi_result.
                ENDIF.
              ENDIF.
            ENDIF.

          ELSE.
            " Sin alternativas, el material principal conserva la cantidad BESI original
            CLEAR ls_besi_result.

            ls_besi_result = VALUE #(
            orden = gs_besi_de-orden
            matnr = gs_besi_de-matnr
            matnr_p = gs_besi_de-matnr
            tma = gs_besi_de-tma
            menge = gs_besi_de-menge ).

            APPEND ls_besi_result TO lt_besi_result.
          ENDIF.
        ENDLOOP.

        " La clave documentada de FIS es ORDEN+MATNR. No sobrescribir otro principal/TMA.
        " No se suman procedencias incompatibles

        LOOP AT lt_besi_result INTO DATA(ls_destination).

          READ TABLE lt_destinations ASSIGNING FIELD-SYMBOL(<ls_destination>)
          WITH TABLE KEY orden = ls_destination-orden matnr = ls_destination-matnr.

          IF sy-subrc = 0.

            IF <ls_destination>-matnr_p <> ls_destination-matnr_p
            OR <ls_destination>-tma <> ls_destination-tma.

              INSERT ls_destination-orden INTO TABLE lt_conflict_orders.
              INSERT VALUE #(
              orden = ls_destination-orden
              message = |FIS KEY conflict FOR ORDER { ls_destination-orden }, material { ls_destination-matnr }: different principal OR TMA| )
              INTO TABLE gt_order_errors.
            ENDIF.

          ELSE.
            INSERT ls_destination INTO TABLE lt_destinations.
          ENDIF.
        ENDLOOP.

        LOOP AT lt_conflict_orders INTO DATA(lv_conflict_order).
          DELETE lt_besi_result WHERE orden = lv_conflict_order.
          DELETE TABLE lt_calculated_orders FROM lv_conflict_order.
        ENDLOOP.

        IF lt_besi_result IS NOT INITIAL.

          MODIFY /vwk/pl0toc_fis FROM TABLE lt_besi_result.
          DATA(lv_save_subrc) = sy-subrc.

          IF lv_save_subrc = 0.

            COMMIT WORK AND WAIT.
            DATA(lv_commit_subrc) = sy-subrc.

          ELSE.
            lv_commit_subrc = 4.
          ENDIF.

          IF lv_commit_subrc <> 0.
            gv_file_error = 'FIS batch persistence or commit failed; earlier batches are retained'.

            ROLLBACK WORK.
            RETURN.
          ENDIF.
        ENDIF.

        " Un cálculo válido de cero también termina, aunque no haya filas que guardar
        LOOP AT lt_calculated_orders INTO DATA(lv_calculated_order).
          INSERT lv_calculated_order INTO TABLE gt_prepared_orders.
        ENDLOOP.

        REFRESH lt_ordenes_procesar.

      ELSE.
        APPEND ls_ordenes_procesar TO lt_ordenes_procesar.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _validar_grupo_alternativas.

    " Referencia original: _PROCESS_TABLWW_GROUP
    " Helper original: aceptar sólo grupos cuya suma es múltiplo de cien
    DATA: lt_alternas        TYPE STANDARD TABLE OF ty_alterna WITH DEFAULT KEY,
          ls_tefa            TYPE ty_tabeaf,
          lv_suma            TYPE i,
          lt_prioridades     TYPE tyt_plan_priorities,
          lv_prioridad       TYPE i,
          lv_error_prioridad TYPE string,
          lt_efectivas       TYPE SORTED TABLE OF ty_alterna WITH UNIQUE KEY matnr,
          ls_efectiva        TYPE ty_alterna.

    lv_suma = 0.
    LOOP AT it_group INTO DATA(ls_row).
      APPEND VALUE ty_alterna(
      matnr = ls_row-matnr
      porc_uso = ls_row-porc_uso ) TO lt_alternas.

      lv_suma += + ls_row-porc_uso.

      ls_efectiva = VALUE #( matnr = ls_row-matnr porc_uso = ls_row-porc_uso ).
      COLLECT ls_efectiva INTO lt_efectivas.
    ENDLOOP.

    IF lv_suma MOD 100 = 0.
      ls_tefa-tma = it_group[ 1 ]-tma.
      ls_tefa-matnr_p = it_group[ 1 ]-matnr_p.
      ls_tefa-alternas = lt_alternas.
      APPEND ls_tefa TO gt_tabeaf.

      CLEAR: ls_row.
      "cero efectivo nunca habilita consumo; agregar por material antes del POSIC
      LOOP AT it_group INTO ls_row WHERE matnr <> ls_tefa-matnr_p AND porc_uso > 0.

        READ TABLE lt_efectivas INTO ls_efectiva WITH TABLE KEY matnr = ls_row-matnr.

        IF ls_efectiva-porc_uso <= 0.
          CONTINUE.
        ENDIF.

        IF ls_row-matnr IS INITIAL OR ls_row-posic IS INITIAL.
          lv_error_prioridad = 'Alternative material or POSIC is missing'.
          EXIT.
        ENDIF.

        READ TABLE lt_prioridades INTO DATA(ls_prioridad) WITH KEY matnr = ls_row-matnr.
        IF sy-subrc = 0.
          IF ls_prioridad-posic <> ls_row-posic.
            lv_error_prioridad = |Conflicting POSIC values FOR alternative { ls_row-matnr }|.
            EXIT.
          ENDIF.
          CONTINUE.
        ENDIF.

        IF line_exists( lt_prioridades[ posic = ls_row-posic ] ).
          lv_error_prioridad = |POSIC { ls_row-posic } identifies different alternatives|.
          EXIT.
        ENDIF.

        APPEND VALUE #( tma = ls_tefa-tma
        matnr_p = ls_tefa-matnr_p
        matnr = ls_row-matnr
        posic = ls_row-posic ) TO lt_prioridades.

        CLEAR: ls_row.
      ENDLOOP.

      IF lines( lt_prioridades ) > gc_max_alternatives.
        lv_error_prioridad = 'More than four alternatives for one TMA and principal'.
      ENDIF.

      IF lv_error_prioridad IS NOT INITIAL.
        INSERT VALUE #(
        tma = ls_tefa-tma
        matnr_p = ls_tefa-matnr_p
        message = lv_error_prioridad ) INTO TABLE gt_errores_prioridad.

      ELSE.
        SORT lt_prioridades BY posic.
        LOOP AT lt_prioridades ASSIGNING FIELD-SYMBOL(<ls_prioridad>).

          lv_prioridad += + 1.
          <ls_prioridad>-priority = lv_prioridad.
        ENDLOOP.

        APPEND LINES OF lt_prioridades TO gt_prioridades.
      ENDIF.

    ELSE.
      APPEND LINES OF it_group TO gt_errores.
    ENDIF.
  ENDMETHOD.
  
METHOD _normalizar_grupo_alternativas.
  " Referencia original: _PROCESS_TABEAF_GROUP
  "sumar cada alternativa y normalizar por el porcentaje total
  DATA: lt_result_alter TYPE STANDARD TABLE OF ty_alterna WITH EMPTY KEY
        WITH UNIQUE HASHED KEY material COMPONENTS matnr,
        lv_porc_tot     TYPE /vwk/frz_dsl003-porc_uso.


  LOOP AT is_group-alternas INTO DATA(ls_alt).
    lv_porc_tot = lv_porc_tot + ls_alt-porc_uso.

    READ TABLE lt_result_alter ASSIGNING FIELD-SYMBOL(<ls_existing>)
    WITH TABLE KEY material COMPONENTS matnr = ls_alt-matnr.

    IF sy-subrc = 0.
      <ls_existing>-porc_uso = <ls_existing>-porc_uso + ls_alt-porc_uso.
    ELSE.
      APPEND ls_alt TO lt_result_alter.
    ENDIF.
  ENDLOOP.

  "no inventar porcentajes si el maestro no permite normalizar
  IF lv_porc_tot = 0.

    IF is_group-tma IS INITIAL OR is_group-matnr_p IS INITIAL.
      gv_file_error = 'Alternative percentage total is zero; normalization is undefined'.
      RETURN.
    ENDIF.

    DELETE TABLE gt_tabww_final WITH TABLE KEY tma = is_group-tma matnr_p = is_group-matnr_p.

    DELETE gt_prioridades WHERE tma = is_group-tma AND matnr_p = is_group-matnr_p.

    DELETE TABLE gt_errores_prioridad WITH TABLE KEY tma = is_group-tma matnr_p = is_group-matnr_p.

    WRITE: / 'OC_FIS WARNING ALT_FALLBACK', 'TMA', is_group-tma, 'MATNR_P', is_group-matnr_p,
    'Alternative percentage total is zero; use full principal demand for new FIS'.

    RETURN.
  ENDIF.

  LOOP AT lt_result_alter INTO DATA(ls_media).
    ls_media-porc_uso = ( ls_media-porc_uso / lv_porc_tot ) * '100'.
    MODIFY lt_result_alter FROM ls_media INDEX sy-tabix.
  ENDLOOP.

  INSERT VALUE ty_tabeaf(
  tma = is_group-tma
  matnr_p = is_group-matnr_p
  alternas = lt_result_alter )
  INTO TABLE gt_tabww_final.
ENDMETHOD.

  METHOD _planificar_fase.

    " Objetivo: preparar una fase de un fichero sin contabilizar ni confirmar trabajo
    " Referencia: DESCARGAS_2 -> PROCESAR_ORDENES_2; integración con RUN diferida

    DATA: lt_orders    TYPE tyt_plan_orders,
          ls_order     TYPE ty_plan_order,
          lt_eligible  TYPE tyt_plan_orders,
          lt_index     TYPE HASHED TABLE OF ty_order_index WITH UNIQUE KEY orden,
          lt_seen      TYPE SORTED TABLE OF /vwk/pl0toc_work-work_id WITH UNIQUE KEY table_line,
          lt_conflicts TYPE tyt_orders,
          ls_issue     TYPE ty_plan_issue,
          lv_start     TYPE timestampl,
          lv_step      TYPE timestampl,
          lv_end       TYPE timestampl,
          lv_seconds   TYPE p LENGTH 16 DECIMALS 7,
          lv_count     TYPE i.

    GET TIME STAMP FIELD lv_start.

    IF is_file-file_id IS INITIAL OR is_file-file_type <> gc_file_fis
    OR is_file-process_status = gc_file_blocked
    OR ( iv_phase <> gc_phase_cha AND iv_phase <> gc_phase_pin AND iv_phase <> gc_phase_mon ).

      APPEND VALUE ty_plan_issue(
      file_id = is_file-file_id
      phase = iv_phase
      message = 'Stock planning requires one nonblocked FIS file and CHA, PIN or MON'
       ) TO rs_plan-issues.
      RETURN.
    ENDIF.

    DATA(lt_sources) = it_source_work[].
    SORT lt_sources BY line_from work_id.

    LOOP AT lt_sources INTO DATA(ls_source).
      INSERT ls_source-work_id INTO TABLE lt_seen.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.

      IF ls_source-file_id <> is_file-file_id OR ls_source-phase <> iv_phase
      OR ls_source-work_id IS INITIAL OR ls_source-orden IS INITIAL OR ls_source-tma IS INITIAL
      OR ls_source-line_from < 1 OR ls_source-work_role <> gc_source_role
      OR ls_source-work_type <> gc_work_type OR ls_source-work_status <> gc_pending.

        CLEAR ls_issue.
        ls_issue-file_id = is_file-file_id.
        ls_issue-phase = iv_phase.
        ls_issue-orden = ls_source-orden.
        APPEND ls_source-work_id TO ls_issue-work_ids.
        ls_issue-message = 'Source WORK is outside the requested pending file and phase'.
        APPEND ls_issue TO rs_plan-issues.
        CONTINUE.
      ENDIF.

      READ TABLE lt_index INTO DATA(ls_index) WITH TABLE KEY orden = ls_source-orden.

      IF sy-subrc <> 0.
        CLEAR ls_order.

        ls_order-orden = ls_source-orden.
        ls_order-tma = ls_source-tma.
        APPEND ls_source-work_id TO ls_order-work_ids.
        APPEND ls_order TO lt_orders.
        ls_index-orden = ls_source-orden.
        ls_index-index = lines( lt_orders ).
        INSERT ls_index INTO TABLE lt_index.

      ELSE.
        READ TABLE lt_orders ASSIGNING FIELD-SYMBOL(<ls_order>) INDEX ls_index-index.

        APPEND ls_source-work_id TO <ls_order>-work_ids.
        IF <ls_order>-tma <> ls_source-tma.
          INSERT ls_source-orden INTO TABLE lt_conflicts.
        ENDIF.
      ENDIF.
    ENDLOOP.
    CLEAR: ls_order.
    LOOP AT lt_orders INTO ls_order.
      IF line_exists( lt_conflicts[ table_line = ls_order-orden ] ).

        APPEND VALUE ty_plan_issue(
        file_id = is_file-file_id
        phase = iv_phase
        orden = ls_order-orden
        work_ids = ls_order-work_ids
        message = 'Conflicting TMA values for the same order and phase'
        ) TO rs_plan-issues.

      ELSE.
        APPEND ls_order TO lt_eligible.
      ENDIF.
      CLEAR: ls_order.
    ENDLOOP.

    IF lt_eligible IS INITIAL.
      RETURN.
    ENDIF.

    GET TIME STAMP FIELD lv_step.

    TRY.
        DATA(ls_data) = me->_cargar_datos_fase( lt_eligible ).

      CATCH cx_root INTO DATA(lx_load).

        LOOP AT lt_eligible INTO ls_order.
          APPEND VALUE ty_plan_issue(
          file_id = is_file-file_id
          phase = iv_phase
          orden = ls_order-orden
          work_ids = ls_order-work_ids
          message = lx_load->get_text( )
          ) TO rs_plan-issues.
        ENDLOOP.

        RETURN.
    ENDTRY.

    GET TIME STAMP FIELD lv_end.
    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_end tstmp2 = lv_step ).
    WRITE: / 'OC_PLAN CARGA', is_file-file_id, iv_phase, 'SEGUNDOS', lv_seconds.

    REFRESH lt_orders.
    CLEAR: ls_order.

    LOOP AT lt_eligible INTO ls_order.

      READ TABLE ls_data-previous INTO DATA(ls_previous) WITH TABLE KEY orden = ls_order-orden.

      IF ( iv_phase = gc_phase_cha AND ls_previous-chapa = abap_true )
      OR ( iv_phase = gc_phase_pin AND ls_previous-pintura = abap_true )
      OR ( iv_phase = gc_phase_mon AND ls_previous-montaje = abap_true ).

        CONTINUE.
      ENDIF.

      APPEND ls_order TO lt_orders.
      CLEAR: ls_order.
    ENDLOOP.

    " DESC es elegibilidad heredada, no sustituye el futuro guard de intento WORK
    GET TIME STAMP FIELD lv_step.

    LOOP AT lt_orders INTO ls_order.
      me->_asignar_stock( EXPORTING is_file = is_file iv_phase = iv_phase is_order = ls_order
      CHANGING cs_data = ls_data cs_plan = rs_plan ).
      CLEAR: ls_order.
    ENDLOOP.

    GET TIME STAMP FIELD lv_end.
    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_end tstmp2 = lv_step ).
    WRITE: / 'OC_PLAN ASIGNACION', is_file-file_id, iv_phase, 'SEGUNDOS', lv_seconds.
    GET TIME STAMP FIELD lv_step.

    LOOP AT lt_orders INTO ls_order.
      me->_planificar_ficticios( EXPORTING is_file = is_file iv_phase = iv_phase is_order = ls_order
      CHANGING cs_data = ls_data cs_plan = rs_plan ).
      CLEAR: ls_order.
    ENDLOOP.

    GET TIME STAMP FIELD lv_end.
    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_end tstmp2 = lv_step ).
    WRITE: / 'OC_PLAN FICTICIOS', is_file-file_id, iv_phase, 'SEGUNDOS', lv_seconds.

    " Modificado: agrupar posiciones reales sin perder orden, cantidad ni asignación física.
    me->_agrupar_posiciones( CHANGING cs_plan = rs_plan ).

    lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_end tstmp2 = lv_start ).
    lv_count = lines( rs_plan-positions ).
    WRITE: / 'OC_PLAN TOTAL', is_file-file_id, iv_phase, 'POSICIONES', lv_count, 'SEGUNDOS', lv_seconds.

  ENDMETHOD.

METHOD _cargar_datos_fase.

  " Objetivo: precargar demanda, configuración y stock físico antes de asignar órdenes.
  " Referencia: PROCESAR_ORDENES_2 4230-4578 y sus consultas de ficticios 4790/4848.
  DATA: lt_materials      TYPE tyt_plan_materials,
        lt_parasum        TYPE tyt_plan_parasums,
        lt_mapping        TYPE tyt_plan_mappings,
        lv_exact          TYPE abap_bool,
        lv_principal      TYPE matnr,
        lv_excluded_value TYPE /vwk/pl0toc_cons-valor.

  IF it_orders IS INITIAL.
    RETURN.
  ENDIF.

  SELECT * FROM /vwk/pl0toc_desc
  FOR ALL ENTRIES IN @it_orders
  WHERE orden = @it_orders-orden
  INTO TABLE @rs_data-previous.

  SELECT * FROM /vwk/pl0toc_fis
  FOR ALL ENTRIES IN @it_orders
  WHERE orden = @it_orders-orden
  INTO TABLE @rs_data-needs.

  LOOP AT rs_data-needs INTO DATA(ls_need).

    IF ls_need-matnr IS NOT INITIAL AND ( ls_need-matnr = ls_need-matnr_p
    OR ls_need-matnr_p IS INITIAL OR line_exists( gt_prioridades[
    tma = ls_need-tma matnr_p = ls_need-matnr_p matnr = ls_need-matnr ] ) ).

      INSERT VALUE ty_plan_material( matnr = ls_need-matnr ) INTO TABLE lt_materials.
    ENDIF.

    IF ls_need-matnr_p IS NOT INITIAL.
      INSERT VALUE ty_plan_material( matnr = ls_need-matnr_p ) INTO TABLE lt_materials.
    ENDIF.

    lv_principal = ls_need-matnr_p.

    IF lv_principal IS INITIAL.
      lv_principal = ls_need-matnr.
    ENDIF.

    LOOP AT gt_prioridades INTO DATA(ls_prioridad) WHERE tma = ls_need-tma AND matnr_p = lv_principal.

      INSERT VALUE ty_plan_material( matnr = ls_prioridad-matnr ) INTO TABLE lt_materials.
    ENDLOOP.
  ENDLOOP.

  LOOP AT it_orders INTO DATA(ls_order).
    INSERT VALUE ty_plan_material( matnr = |W0{ ls_order-tma }CHZP50| ) INTO TABLE lt_materials.
    INSERT VALUE ty_plan_material( matnr = |W0{ ls_order-tma }CHZP5A| ) INTO TABLE lt_materials.
  ENDLOOP.

  IF lt_materials IS INITIAL.
    RETURN.
  ENDIF.

  SELECT DISTINCT valor FROM /vwk/pl0toc_cons
  WHERE ampliacion = 'EXCL_DES_P' AND campo = 'MATNR'
  INTO TABLE @DATA(lt_excluded_values).

  LOOP AT lt_excluded_values INTO lv_excluded_value.
    INSERT VALUE ty_plan_material( matnr = lv_excluded_value ) INTO TABLE rs_data-excludes.
  ENDLOOP.

  SELECT matnr, meins FROM mara
  FOR ALL ENTRIES IN @lt_materials
  WHERE matnr = @lt_materials-matnr
  INTO TABLE @rs_data-mara.

  SELECT DISTINCT matnr FROM mard
  FOR ALL ENTRIES IN @lt_materials
  WHERE matnr = @lt_materials-matnr
  AND ( ( werks = '4900' AND lgort = 'OC01' ) OR ( werks = '49XP' AND lgort = 'OC02' ) )
  INTO TABLE @rs_data-mard.

  SELECT matnr, secfab, grulin FROM /vwk/pl0tpp00001
  FOR ALL ENTRIES IN @lt_materials
  WHERE matnr = @lt_materials-matnr
  INTO TABLE @lt_parasum.

  IF lt_parasum IS NOT INITIAL.

    SELECT secfab, grulin, lgtyp, lgber FROM /vwk/pl0wm_p_rel
    FOR ALL ENTRIES IN @lt_parasum
    WHERE lgnum = @gc_almacen
    AND secfab = @lt_parasum-secfab
    AND ( grulin = @lt_parasum-grulin OR grulin = @space )
    INTO TABLE @lt_mapping.

  ENDIF.

  LOOP AT lt_parasum INTO DATA(ls_parasum).
    lv_exact = xsdbool( line_exists( lt_mapping[ secfab = ls_parasum-secfab grulin = ls_parasum-grulin ] ) ).

    LOOP AT lt_mapping INTO DATA(ls_mapping) WHERE secfab = ls_parasum-secfab.

      IF ( lv_exact = abap_true AND ls_mapping-grulin <> ls_parasum-grulin )
      OR ( lv_exact = abap_false AND ls_mapping-grulin IS NOT INITIAL ).
        CONTINUE.
      ENDIF.

      INSERT VALUE ty_plan_route(
      matnr = ls_parasum-matnr
      lgtyp = ls_mapping-lgtyp
      lgber = ls_mapping-lgber
      ) INTO TABLE rs_data-routes.
    ENDLOOP.
  ENDLOOP.

  " Se selecciona cada quant una vez; las vistas PARASUM no multiplican disponibilidad
  SELECT DISTINCT l~lgnum, l~lqnum, l~matnr, l~lgtyp, l~lgpla,
  l~verme, l~meins, l~lenum, l~lgort, l~werks
  FROM lqua AS l
  INNER JOIN vekp AS v
    ON v~exidv = l~lenum
  INNER JOIN lagp AS la
    ON la~lgnum = l~lgnum
    AND la~lgtyp = l~lgtyp
    AND la~lgpla = l~lgpla
  INNER JOIN lein AS ln
    ON ln~lenum = l~lenum
  FOR ALL ENTRIES IN @lt_materials
   WHERE l~matnr = @lt_materials-matnr
   AND l~lgnum = @gc_almacen
   AND l~bestq = @space
   AND l~skzue = @space
   AND l~skzua = @space
   AND l~skzsi = @space
   AND la~skzua = @space
   AND la~skzsi = @space
   AND ln~skzue = @space
   AND ln~skzua = @space
   AND v~vpobj = '12'
   AND ( l~lgort = 'OC01' OR l~lgort = 'OC02' )
   AND l~verme > 0
  INTO TABLE @rs_data-quants.

ENDMETHOD.

  METHOD _asignar_stock.

    " Referencia: PROCESAR_ORDENES_2 4542-4705; sustituye el reset incorrecto de 4628.

    DATA: lt_candidates      TYPE STANDARD TABLE OF ty_candidate WITH EMPTY KEY,
          ls_candidate       TYPE ty_candidate,
          lv_candidate       TYPE matnr,
          lt_group_materials TYPE tyt_plan_materials,
          ls_group_material  TYPE ty_plan_material,
          lt_ranked          TYPE STANDARD TABLE OF ty_candidate WITH EMPTY KEY,
          lt_ranks           TYPE SORTED TABLE OF i WITH UNIQUE KEY table_line,
          lv_matches         TYPE i,
          lv_invalid         TYPE abap_bool,
          lt_phases          TYPE SORTED TABLE OF lqua-lgtyp WITH UNIQUE KEY table_line,
          lv_storage         TYPE lqua-lgtyp,
          lv_stage           TYPE i,
          lv_remaining       TYPE /vwk/pl0toc_fis-menge,
          lv_take            TYPE /vwk/pl0toc_fis-menge,
          lv_principal       TYPE matnr,
          lt_choices         TYPE STANDARD TABLE OF ty_choice WITH EMPTY KEY,
          ls_choice          TYPE ty_choice,
          ls_position        TYPE ty_plan_position,
          ls_issue           TYPE ty_plan_issue,
          lv_found           TYPE abap_bool,
          lv_reason          TYPE string,
          lv_issue_origin    TYPE /vwk/pl0toc_work-origin_key,
          lv_negative_origin TYPE /vwk/pl0toc_work-origin_key,
          lt_eligible_needs  LIKE cs_data-needs,
          ls_omission        TYPE ty_plan_issue,
          lv_legacy_origin   TYPE /vwk/pl0toc_work-origin_key,
          lt_phase_needs     LIKE cs_data-needs.

    CLEAR ls_issue.
    ls_issue-file_id = is_file-file_id.
    ls_issue-phase = iv_phase.
    ls_issue-orden = is_order-orden.
    ls_issue-work_ids = is_order-work_ids.
    ls_issue-operation = gc_op_baja.

    IF line_exists( gt_failed_preparation[ table_line = is_order-orden ] ) OR gv_master_error IS NOT INITIAL.
      ls_issue-message = 'FIS/master preparation failed for this order; material operations are not eligible'.
      APPEND ls_issue TO cs_plan-issues.
      RETURN.
    ENDIF.

    " Excluir intentos anteriores antes de reservar stock compartido.
    lv_issue_origin = |OC:{ is_order-orden }:{ iv_phase }:{ gc_op_baja }|.
    lv_legacy_origin = |OC:{ is_order-orden }:{ iv_phase }:{ gc_op_baja_legacy }|.
    lv_negative_origin = |OC:{ is_order-orden }:{ iv_phase }:{ gc_op_negativa }|.

    IF line_exists( gt_attempted_work[ origin_key = lv_issue_origin ] )
    OR line_exists( gt_attempted_work[ origin_key = lv_legacy_origin ] )
    OR line_exists( gt_attempted_work[ origin_key = lv_negative_origin ] ).
      " Ya se clasificará el intento persistido; no contaminar la operación de otras órdenes nuevas.
      RETURN.
    ENDIF.

    " Lla prioridad procede del POSIC validado del maestro
    " Valida toda la orden antes de reservar
    LOOP AT cs_data-needs INTO DATA(ls_need) WHERE orden = is_order-orden.
      lv_found = abap_true.
      IF line_exists( cs_data-excludes[ matnr = ls_need-matnr ] ).
        CONTINUE.
      ENDIF.

      IF ls_need-menge = 0.
        CONTINUE.
      ENDIF.

      IF ls_need-menge < 0.
        ls_omission = ls_issue.
        ls_omission-warning_step = gc_step_neg_skip.
        ls_omission-message = |Material { ls_need-matnr } omitted: negative FIS DEMAND ({ ls_need-menge })|.
        IF NOT line_exists( cs_plan-omissions[
          file_id = ls_omission-file_id
          phase = ls_omission-phase
          orden = ls_omission-orden
          message = ls_omission-message ] ).
          APPEND ls_omission TO cs_plan-omissions.
        ENDIF.
        CONTINUE.
      ENDIF.

      IF NOT line_exists( cs_data-mard[ matnr = ls_need-matnr ] ).
        ls_omission = ls_issue.
        ls_omission-message = |Material { ls_need-matnr } omitted: missing OC MARD extension (4900/OC01 OR 49XP/OC02)|.
        IF NOT line_exists( cs_plan-omissions[
          file_id = ls_omission-file_id
          phase = ls_omission-phase
          orden = ls_omission-orden
          message = ls_omission-message ] ).
          APPEND ls_omission TO cs_plan-omissions.
        ENDIF.
        CONTINUE.
      ENDIF.
      APPEND ls_need TO lt_eligible_needs.
    ENDLOOP.

    LOOP AT lt_eligible_needs INTO ls_need.
      lv_principal = ls_need-matnr_p.

      IF lv_principal IS INITIAL.
        lv_principal = ls_need-matnr.
      ENDIF.

      READ TABLE gt_errores_prioridad INTO DATA(ls_error_prioridad)
      WITH TABLE KEY tma = is_order-tma matnr_p = lv_principal.

      IF sy-subrc = 0.
        ls_issue-message = ls_error_prioridad-message.
        APPEND ls_issue TO cs_plan-issues.
        RETURN.
      ENDIF.

      " validar FIS histórico antes de reservar cualquier quant de la orden
      IF ls_need-menge > 0 AND ls_need-matnr_p IS NOT INITIAL AND ls_need-matnr <> ls_need-matnr_p
      AND NOT line_exists( gt_prioridades[ tma = ls_need-tma matnr_p = ls_need-matnr_p matnr = ls_need-matnr ] ).

        ls_issue-message = |Historical FIS alternative { ls_need-matnr } has NO eligible positive percentage; recalculate/reconcile the ORDER|.
        APPEND ls_issue TO cs_plan-issues.
        RETURN.
      ENDIF.

      CLEAR: lv_reason.
      READ TABLE cs_data-mara INTO DATA(ls_mara) WITH TABLE KEY matnr = ls_need-matnr.

      IF sy-subrc <> 0 OR ls_mara-meins IS INITIAL.
        lv_reason = |Missing material UNIT FOR { ls_need-matnr }|.

      ELSEIF ls_need-menge < 0.
        lv_reason = |Negative INPUT DEMAND FOR { ls_need-matnr }|.

      ELSEIF ls_need-tma <> is_order-tma.
        lv_reason = |FIS TMA differs FROM source WORK FOR { ls_need-matnr }|.
      ENDIF.

      IF lv_reason IS NOT INITIAL.
        ls_issue-message = lv_reason.
        APPEND ls_issue TO cs_plan-issues.
        RETURN.
      ENDIF.

      REFRESH lt_phases.

      LOOP AT cs_data-routes INTO DATA(ls_route) WHERE matnr = ls_need-matnr.

        IF ls_route-lgtyp <> 'ISC' AND ls_route-lgtyp <> 'SUP'.
          INSERT ls_route-lgtyp INTO TABLE lt_phases.
        ENDIF.
      ENDLOOP.

      IF lines( lt_phases ) <> 1.
        ls_omission = ls_issue.
        ls_omission-warning_step = gc_step_route_skip.
        ls_omission-message = |Material { ls_need-matnr } omitted: has NO UNIQUE productive storage TYPE|.

        IF NOT line_exists( cs_plan-omissions[ file_id = ls_omission-file_id
        phase = ls_omission-phase orden = ls_omission-orden message = ls_omission-message ] ).

          APPEND ls_omission TO cs_plan-omissions.
        ENDIF.
        CONTINUE.
      ENDIF.

      IF NOT line_exists( lt_phases[ table_line = iv_phase ] ).
        CONTINUE.
      ENDIF.

      READ TABLE cs_data-mara INTO DATA(ls_principal) WITH TABLE KEY matnr = lv_principal.

      IF sy-subrc <> 0 OR ls_principal-meins <> ls_mara-meins
      OR NOT line_exists( cs_data-mard[ matnr = lv_principal ] ).

        ls_issue-message = |Cannot plan principal negative: missing extension OR compatible UNIT FOR { lv_principal }|.
        APPEND ls_issue TO cs_plan-issues.
        RETURN.
      ENDIF.

      IF ls_need-matnr <> lv_principal
        AND NOT line_exists( gt_prioridades[ tma = is_order-tma matnr_p = lv_principal matnr = ls_need-matnr ] ).

        ls_issue-message = |Missing OR ambiguous alternative priority FOR principal { lv_principal }|.
        APPEND ls_issue TO cs_plan-issues.
        RETURN.
      ENDIF.
      APPEND ls_need TO lt_phase_needs.
    ENDLOOP.

*    LOOP AT lt_eligible_needs INTO ls_need.
LOOP AT lt_phase_needs INTO ls_need.
      " Los metadatos y la unicidad de fase ya se validaron para toda la orden.
      READ TABLE cs_data-mara INTO ls_mara WITH TABLE KEY matnr = ls_need-matnr.
      REFRESH lt_phases.

*      LOOP AT cs_data-routes INTO ls_route WHERE matnr = ls_need-matnr.
*        IF ls_route-lgtyp <> 'ISC' AND ls_route-lgtyp <> 'SUP'.
*          INSERT ls_route-lgtyp INTO TABLE lt_phases.
*        ENDIF.
*      ENDLOOP.
*
*      READ TABLE lt_phases INTO DATA(lv_productive) INDEX 1.
*      IF lv_productive <> iv_phase.
*        CONTINUE.
*      ENDIF.

      REFRESH lt_candidates.
      CLEAR ls_candidate.

      ls_candidate-matnr = ls_need-matnr.
      ls_candidate-priority = -1.
      APPEND ls_candidate TO lt_candidates.

      lv_principal = ls_need-matnr_p.
      IF lv_principal IS INITIAL.
        lv_principal = ls_need-matnr.
      ENDIF.

      REFRESH lt_ranked.

      ls_candidate-matnr = lv_principal.
      ls_candidate-priority = 0.

      IF lv_principal <> ls_need-matnr.
        APPEND ls_candidate TO lt_ranked.
      ENDIF.

      " Principal antes de alternativas 1..4
      " el mapa POSIC sólo contiene alternativas con porcentaje efectivo positivo
      LOOP AT gt_prioridades INTO DATA(ls_priority) WHERE tma = is_order-tma AND matnr_p = lv_principal.

        IF ls_priority-matnr <> ls_need-matnr
        AND NOT line_exists( cs_data-excludes[ matnr = ls_priority-matnr ] ).

          CLEAR ls_candidate.
          ls_candidate-matnr = ls_priority-matnr.
          ls_candidate-priority = ls_priority-priority.
          APPEND ls_candidate TO lt_ranked.
        ENDIF.
      ENDLOOP.

      SORT lt_ranked BY priority matnr.

      APPEND LINES OF lt_ranked TO lt_candidates.
      lv_remaining = ls_need-menge.

      LOOP AT lt_candidates INTO ls_candidate.
        lv_candidate = ls_candidate-matnr.

        IF lv_remaining <= 0.
          EXIT.
        ENDIF.

        IF line_exists( cs_data-excludes[ matnr = lv_candidate ] )
         OR NOT line_exists( cs_data-mard[ matnr = lv_candidate ] ).
          CONTINUE.
        ENDIF.

        CLEAR ls_principal.

        READ TABLE cs_data-mara INTO ls_principal WITH TABLE KEY matnr = lv_candidate.

        IF sy-subrc <> 0 OR ls_principal-meins <> ls_mara-meins.
          ls_issue-message = |Missing OR incompatible substitute UNIT FOR { lv_candidate }|.
          APPEND ls_issue TO cs_plan-issues.
          CONTINUE.
        ENDIF.

        DO 3 TIMES.
          lv_stage = sy-index.

          CASE lv_stage.
            WHEN 1.
              lv_storage = iv_phase.
            WHEN 2.
              lv_storage = 'ISC'.
            WHEN 3.
              lv_storage = 'SUP'.
          ENDCASE.

          REFRESH lt_choices.

          LOOP AT cs_data-routes INTO ls_route WHERE matnr = lv_candidate AND lgtyp = lv_storage.

            LOOP AT cs_data-quants INTO DATA(ls_quant) WHERE matnr = lv_candidate AND lgtyp = lv_storage AND verme > 0.

              IF ls_quant-lgnum <> gc_almacen OR ls_quant-lqnum IS INITIAL
              OR ls_quant-lenum IS INITIAL OR ls_quant-meins <> ls_mara-meins.
                CONTINUE.
              ENDIF.

              CLEAR ls_choice.
              ls_choice-lgnum = ls_quant-lgnum.
              ls_choice-lqnum = ls_quant-lqnum.
              ls_choice-lgber = ls_route-lgber.
              ls_choice-lgpla = ls_quant-lgpla.
              ls_choice-lenum = ls_quant-lenum.
              APPEND ls_choice TO lt_choices.
            ENDLOOP.
          ENDLOOP.

          SORT lt_choices BY lgber lgpla lenum lqnum.
          DELETE ADJACENT DUPLICATES FROM lt_choices COMPARING ALL FIELDS.

          CLEAR ls_choice.
          LOOP AT lt_choices INTO ls_choice.
            IF lv_remaining <= 0.
              EXIT.
            ENDIF.

            READ TABLE cs_data-quants ASSIGNING FIELD-SYMBOL(<ls_quant>)
            WITH TABLE KEY lgnum = ls_choice-lgnum lqnum = ls_choice-lqnum.

            IF sy-subrc <> 0 OR <ls_quant>-verme <= 0.
              CONTINUE.
            ENDIF.

            lv_take = nmin( val1 = lv_remaining val2 = <ls_quant>-verme ).

            CLEAR ls_position.
            ls_position-file_id = is_file-file_id.
            ls_position-header_text = is_file-original_name.
            ls_position-item_text = is_order-orden.
            ls_position-phase = iv_phase.
            ls_position-operation = gc_op_baja.
            ls_position-orden = is_order-orden.
            ls_position-tma = is_order-tma.
            ls_position-work_ids = is_order-work_ids.
            ls_position-matnr = lv_candidate.
            ls_position-matnr_p = lv_principal.
            ls_position-menge = lv_take.
            ls_position-meins = <ls_quant>-meins.
            ls_position-lgnum = <ls_quant>-lgnum.
            ls_position-lqnum = <ls_quant>-lqnum.
            ls_position-lenum = <ls_quant>-lenum.
            ls_position-lgtyp = <ls_quant>-lgtyp.
            ls_position-lgpla = <ls_quant>-lgpla.
            ls_position-lgber = ls_choice-lgber.
            ls_position-lgort = <ls_quant>-lgort.
            " el centro procede del quant; el centro de coste conserva la regla original.
            ls_position-werks = <ls_quant>-werks.
            ls_position-kostl = gc_cost_center.
            ls_position-bwart = '201'.
            APPEND ls_position TO cs_plan-positions.

            " Reserva por quant, no por HU completa ni por vista repetida de PARASUM.
            <ls_quant>-verme = <ls_quant>-verme - lv_take.
            lv_remaining = lv_remaining - lv_take.
          ENDLOOP.

          IF lv_remaining <= 0.
            EXIT.
          ENDIF.
        ENDDO.
      ENDLOOP.

      IF lv_remaining > 0.
        CLEAR ls_principal.
        READ TABLE cs_data-mara INTO ls_principal WITH TABLE KEY matnr = lv_principal.

        IF sy-subrc <> 0 OR ls_principal-meins <> ls_mara-meins
        OR NOT line_exists( cs_data-mard[ matnr = lv_principal ] ).
          ls_issue-message = |Cannot plan principal negative: missing extension OR compatible UNIT FOR { lv_principal }|.
          APPEND ls_issue TO cs_plan-issues.
          CONTINUE.
        ENDIF.

        CLEAR ls_position.
        ls_position-file_id = is_file-file_id.
        ls_position-header_text = is_file-original_name.
        ls_position-item_text = is_order-orden.
        ls_position-phase = iv_phase.
        ls_position-operation = gc_op_negativa.
        ls_position-orden = is_order-orden.
        ls_position-tma = is_order-tma.
        ls_position-work_ids = is_order-work_ids.
        ls_position-matnr = lv_principal.
        ls_position-matnr_p = lv_principal.
        ls_position-menge = lv_remaining.
        ls_position-meins = ls_principal-meins.
        ls_position-lgnum = gc_almacen.
        ls_position-lgtyp = 'NOC'.
        " PROCESAR_STOCK_NEGATIVO_AGRUP 7617-7622 utiliza 4900/NEG1.
        ls_position-lgort = 'NEG1'.
        ls_position-werks = gc_fictitious_plant.
        ls_position-kostl = gc_cost_center.

        CASE iv_phase.
          WHEN gc_phase_cha.
            ls_position-lgpla = 'R800'.
            ls_position-bwart = 'ZNC'.
          WHEN gc_phase_pin.
            ls_position-lgpla = 'L700'.
            ls_position-bwart = 'ZNP'.
          WHEN gc_phase_mon.
            ls_position-lgpla = 'M700'.
            ls_position-bwart = 'ZNM'.
        ENDCASE.
        APPEND ls_position TO cs_plan-positions.
      ENDIF.
    ENDLOOP.

    IF lv_found = abap_false AND NOT line_exists( gt_ready_preparation[ table_line = is_order-orden ] ).
      ls_issue-message = 'No prepared FIS needs for the phase order'.
      APPEND ls_issue TO cs_plan-issues.
    ENDIF.
  ENDMETHOD.

  METHOD _planificar_ficticios.

    " Modificado: declaraciones auxiliares verificadas al inicio y comentarios de consultas a base de datos aclarados.
    " Objetivo: una unidad ficticia por orden sin anticipar HU de altas aún no ejecutadas.
    " Referencia: PROCESAR_ORDENES_2 4743-4891. No contiene consultas a base de datos ni llamadas logísticas.
    DATA: ls_position          TYPE ty_plan_position,
          ls_issue             TYPE ty_plan_issue,
          lv_material          TYPE matnr,
          lv_location          TYPE lqua-lgpla,
          lv_remaining         TYPE /vwk/pl0toc_fis-menge,
          lv_take              TYPE /vwk/pl0toc_fis-menge,
          lt_choices           TYPE tyt_plan_quants,
          lv_receipt_valid   TYPE abap_bool,
*          lv_issue_blocked   TYPE abap_bool,
          lv_receipt_origin    TYPE /vwk/pl0toc_work-origin_key,
*          lv_issue_origin    TYPE /vwk/pl0toc_work-origin_key,
*          lv_negative_origin TYPE /vwk/pl0toc_work-origin_key.
          lv_fictitious_origin TYPE /vwk/pl0toc_work-origin_key,
          lv_legacy_origin     TYPE /vwk/pl0toc_work-origin_key.

    CLEAR ls_position.
    ls_position-file_id = is_file-file_id.
    ls_position-header_text = is_file-original_name.
    ls_position-item_text = is_order-orden.
    ls_position-phase = iv_phase.
    ls_position-orden = is_order-orden.
    ls_position-tma = is_order-tma.
    ls_position-work_ids = is_order-work_ids.
    ls_position-menge = 1.
    ls_position-meins = 'ST'.
    ls_position-lgnum = gc_almacen.
    ls_position-lgtyp = 'FOC'.
    ls_position-lgber = '001'.
    ls_position-lgort = 'OC01'.
    ls_position-werks = gc_fictitious_plant.
    ls_position-kostl = gc_cost_center.
    ls_position-fictitious = abap_true.

    " marcar explícitamente la clave ficticia para no compactar sus unidades por orden.
    " Alta y baja son operaciones independientes; un rechazo de baja no impide el alta.
    lv_receipt_origin = |OC:{ is_order-orden }:{ iv_phase }:RECEIPT|.

    IF ( iv_phase = gc_phase_cha OR iv_phase = gc_phase_pin )
    AND NOT line_exists( gt_attempted_work[ origin_key = lv_receipt_origin ] ).

      ls_position-operation = gc_op_alta.
      ls_position-bwart = '202'.

      IF iv_phase = gc_phase_cha.
        ls_position-matnr = |W0{ is_order-tma }CHZP50|.
        ls_position-lgpla = 'R800'.

      ELSE.
        ls_position-matnr = |W0{ is_order-tma }CHZP5A|.
        ls_position-lgpla = 'L900'.
      ENDIF.

      ls_position-matnr_p = ls_position-matnr.

      READ TABLE cs_data-mara INTO DATA(ls_material) WITH TABLE KEY matnr = ls_position-matnr.

      lv_receipt_valid = xsdbool(
      sy-subrc = 0
      AND ls_material-meins = 'ST'
      AND line_exists( cs_data-mard[ matnr = ls_position-matnr ] ) ).

      IF lv_receipt_valid = abap_true.
        APPEND ls_position TO cs_plan-positions.

      ELSE.
        CLEAR ls_issue.
        ls_issue-file_id = is_file-file_id.
        ls_issue-phase = iv_phase.
        ls_issue-operation = gc_op_alta.
        ls_issue-orden = is_order-orden.
        ls_issue-work_ids = is_order-work_ids.
        ls_issue-message = |Missing fictitious material extension OR ST UNIT FOR { ls_position-matnr }|.
        APPEND ls_issue TO cs_plan-issues.
      ENDIF.
      " El alta sólo genera intención: no incrementa cs_data-quants.
    ENDIF.

    IF iv_phase <> gc_phase_pin AND iv_phase <> gc_phase_mon.
      RETURN.
    ENDIF.

*    lv_issue_origin = |OC:{ is_order-orden }:{ iv_phase }:ISSUE|.
*    lv_negative_origin = |OC:{ is_order-orden }:{ iv_phase }:NEGATIVE|.
*
*    IF line_exists( gt_attempted_work[ origin_key = lv_issue_origin ] )
*    OR line_exists( gt_attempted_work[ origin_key = lv_negative_origin ] ).
*      RETURN.
*    ENDIF.
*
*    lv_issue_blocked = xsdbool(
*    line_exists( cs_plan-issues[ file_id = is_file-file_id phase = iv_phase orden = is_order-orden operation = gc_op_baja ] ) ).
*
*    IF lv_issue_blocked = abap_true.
*      RETURN.
*    ENDIF.

    lv_fictitious_origin = |OC:{ is_order-orden }:{ iv_phase }:{ gc_op_baja_ficticia }|.
    lv_legacy_origin = |OC:{ is_order-orden }:{ iv_phase }:{ gc_op_baja_legacy }|.

    IF line_exists( gt_attempted_work[ origin_key = lv_fictitious_origin ] )
    OR line_exists( gt_attempted_work[ origin_key = lv_legacy_origin ] ).
      RETURN.
    ENDIF.

    IF iv_phase = gc_phase_pin.
      lv_material = |W0{ is_order-tma }CHZP50|.
      lv_location = 'R800'.

    ELSE.
      lv_material = |W0{ is_order-tma }CHZP5A|.
      lv_location = 'L900'.
    ENDIF.

    CLEAR: ls_issue, ls_material.

    ls_issue-file_id = is_file-file_id.
    ls_issue-phase = iv_phase.
*      ls_issue-operation = gc_op_baja.
    ls_issue-operation = gc_op_baja_ficticia.
    ls_issue-orden = is_order-orden.
    ls_issue-work_ids = is_order-work_ids.

    READ TABLE cs_data-mara INTO ls_material WITH TABLE KEY matnr = lv_material.
    IF sy-subrc <> 0 OR ls_material-meins <> 'ST'
    OR NOT line_exists( cs_data-mard[ matnr = lv_material ] ).

      ls_issue-message = |Missing fictitious material extension OR ST UNIT FOR { lv_material }|.

      APPEND ls_issue TO cs_plan-issues.
      RETURN.
    ENDIF.

    lv_remaining = 1.

    REFRESH lt_choices.

    LOOP AT cs_data-quants INTO DATA(ls_choice) WHERE matnr = lv_material AND lgtyp = 'FOC'
    AND lgpla = lv_location AND verme > 0.

      IF ls_choice-lgnum = gc_almacen AND ls_choice-lqnum IS NOT INITIAL
      AND ls_choice-lenum IS NOT INITIAL AND ls_choice-meins = 'ST' AND ls_choice-lgort = 'OC01'.

        INSERT ls_choice INTO TABLE lt_choices.

        lv_remaining -= nmin( val1 = lv_remaining val2 = ls_choice-verme ).
        IF lv_remaining = 0.
          EXIT.
        ENDIF.
      ENDIF.
    ENDLOOP.

    " Omitir la unidad completa antes de reservar cualquier quant si falta stock físico.
    IF lv_remaining > 0.
      ls_issue-message = |Fictitious issue FOR { lv_material } omitted: missing { lv_remaining } ST OF eligible stock|.
      APPEND ls_issue TO cs_plan-fictitious_omissions.
      RETURN.
    ENDIF.
    lv_remaining = 1.

    CLEAR: ls_choice.
    LOOP AT lt_choices INTO ls_choice.

      IF lv_remaining <= 0.
        EXIT.
      ENDIF.

      READ TABLE cs_data-quants ASSIGNING FIELD-SYMBOL(<ls_quant>)
      WITH TABLE KEY lgnum = ls_choice-lgnum lqnum = ls_choice-lqnum.

      IF sy-subrc <> 0 OR <ls_quant>-verme <= 0.
        CONTINUE.
      ENDIF.

      lv_take = nmin( val1 = lv_remaining val2 = <ls_quant>-verme ).
*      ls_position-operation = gc_op_baja.
      ls_position-operation = gc_op_baja_ficticia.
      ls_position-bwart = '201'.
      ls_position-matnr = lv_material.
      ls_position-matnr_p = lv_material.
      ls_position-menge = lv_take.
      ls_position-lgpla = lv_location.
      ls_position-lqnum = <ls_quant>-lqnum.
      ls_position-lenum = <ls_quant>-lenum.
      ls_position-werks = <ls_quant>-werks.
      APPEND ls_position TO cs_plan-positions.
      <ls_quant>-verme -= lv_take.
      lv_remaining -= lv_take.

      CLEAR: ls_choice.
    ENDLOOP.

  ENDMETHOD.
  
  METHOD _agrupar_posiciones.

    "una posición real compatible conserva todas sus aportaciones y órdenes.
    " Los textos se conservan completos; su traslado a documentos SAP corresponde al ejecutor.
    DATA: lt_index            TYPE HASHED TABLE OF ty_item_index
          WITH UNIQUE KEY file_id phase operation matnr werks lgort meins bwart kostl destination_type destination_bin,
          lt_order_quantities TYPE SORTED TABLE OF ty_order_quantity WITH UNIQUE KEY orden,
          ls_index            TYPE ty_item_index,
          ls_group            TYPE ty_grouped_position,
          ls_issue            TYPE ty_plan_issue,
          lv_index            TYPE i,
          lv_mergeable        TYPE abap_bool.

    CLEAR cs_plan-grouped_positions.

    LOOP AT cs_plan-positions INTO DATA(ls_raw).

      IF ls_raw-file_id IS INITIAL OR ls_raw-phase IS INITIAL OR ls_raw-operation IS INITIAL
      OR ls_raw-matnr IS INITIAL OR ls_raw-werks IS INITIAL OR ls_raw-lgort IS INITIAL
      OR ls_raw-meins IS INITIAL OR ls_raw-bwart IS INITIAL OR ls_raw-kostl IS INITIAL
      OR ls_raw-orden IS INITIAL OR ls_raw-menge <= 0
      OR ( ls_raw-operation = gc_op_alta AND ( ls_raw-fictitious <> abap_true OR ls_raw-menge <> 1
          OR ls_raw-lgtyp <> gc_final_storage OR ls_raw-lgpla IS INITIAL ) ).

        CLEAR ls_issue.
        ls_issue-file_id = ls_raw-file_id.
        ls_issue-phase = ls_raw-phase.
        ls_issue-operation = ls_raw-operation.
        ls_issue-orden = ls_raw-orden.
        ls_issue-work_ids = ls_raw-work_ids.
*        ls_issue-message = 'Posting dimensions, positive quantity or one-unit fictitious receipt are invalid'.
        ls_issue-message = 'Invalid posting dimensions, quantity or source unit and destination for a fictitious receipt'.
        APPEND ls_issue TO cs_plan-issues.
        CONTINUE.
      ENDIF.

      CLEAR ls_index.
      ls_index-file_id = ls_raw-file_id.
      ls_index-phase = ls_raw-phase.
      ls_index-operation = ls_raw-operation.
      ls_index-matnr = ls_raw-matnr.
      ls_index-werks = ls_raw-werks.
      ls_index-lgort = ls_raw-lgort.
      ls_index-meins = ls_raw-meins.
      ls_index-bwart = ls_raw-bwart.
      ls_index-kostl = ls_raw-kostl.

      IF ls_raw-operation = gc_op_alta.
        ls_index-destination_type = ls_raw-lgtyp.
        ls_index-destination_bin = ls_raw-lgpla.
      ENDIF.

      lv_mergeable = xsdbool( ls_raw-fictitious = abap_false
      OR ls_raw-operation = gc_op_alta
      OR ls_raw-operation = gc_op_baja_ficticia ).

      READ TABLE lt_index INTO ls_index WITH TABLE KEY
      file_id = ls_raw-file_id phase = ls_raw-phase operation = ls_raw-operation
      matnr = ls_raw-matnr werks = ls_raw-werks lgort = ls_raw-lgort
      meins = ls_raw-meins bwart = ls_raw-bwart kostl = ls_raw-kostl
      destination_type = ls_index-destination_type destination_bin = ls_index-destination_bin.

      IF sy-subrc = 0 AND lv_mergeable = abap_true.
        lv_index = ls_index-index.
      ELSE.

        CLEAR ls_group.
        ls_group-posting = ls_raw.
        ls_group-posting-menge = 0.

*        IF ls_raw-fictitious = abap_false.
        IF lv_mergeable = abap_true.
          " El origen físico no pertenece a la posición compactada sino a sus aportaciones
          CLEAR: ls_group-posting-orden, ls_group-posting-tma, ls_group-posting-work_ids,
          ls_group-posting-matnr_p, ls_group-posting-lqnum, ls_group-posting-lenum.

          IF ls_raw-operation <> gc_op_alta.
            CLEAR: ls_group-posting-lgtyp, ls_group-posting-lgpla, ls_group-posting-lgber.
          ENDIF.
        ENDIF.

        APPEND ls_group TO cs_plan-grouped_positions.

        lv_index = lines( cs_plan-grouped_positions ).

*        IF ls_raw-fictitious = abap_false.
        IF lv_mergeable = abap_true.
          ls_index-index = lv_index.
          INSERT ls_index INTO TABLE lt_index.
        ENDIF.
      ENDIF.

      READ TABLE cs_plan-grouped_positions ASSIGNING FIELD-SYMBOL(<ls_group>) INDEX lv_index.
      <ls_group>-posting-menge = <ls_group>-posting-menge + ls_raw-menge.

      APPEND ls_raw TO <ls_group>-contributions.
    ENDLOOP.

    LOOP AT cs_plan-grouped_positions ASSIGNING <ls_group>.
      REFRESH: lt_order_quantities.

      LOOP AT <ls_group>-contributions INTO ls_raw.

        READ TABLE lt_order_quantities ASSIGNING FIELD-SYMBOL(<ls_order_quantity>) WITH TABLE KEY orden = ls_raw-orden.

        IF sy-subrc = 0.
          <ls_order_quantity>-menge += ls_raw-menge.

        ELSE.
          INSERT VALUE #( orden = ls_raw-orden menge = ls_raw-menge ) INTO TABLE lt_order_quantities.
        ENDIF.
      ENDLOOP.

      LOOP AT lt_order_quantities INTO DATA(ls_order_quantity).

        APPEND |{ ls_order_quantity-orden } { ls_order_quantity-menge } { <ls_group>-posting-meins }|
        TO <ls_group>-order_text_lines.
      ENDLOOP.

      <ls_group>-posting-item_text = concat_lines_of(
      table = <ls_group>-order_text_lines
      sep = cl_abap_char_utilities=>newline ).

      " Una incidencia bloquea la operación agrupada, no el alta o la baja independiente.
      <ls_group>-blocked = xsdbool(
      line_exists( cs_plan-issues[
      file_id = <ls_group>-posting-file_id
      phase = <ls_group>-posting-phase
      operation = <ls_group>-posting-operation ] ) ).
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _reservar_operacion.

    " reservar todo el grupo y sus identidades de negocio
    DATA: lt_rows   TYPE tyt_source_work,
          ls_claim  TYPE /vwk/pl0toc_work,
          lt_orders TYPE tyt_orders,
          lv_now    TYPE timestampl.

    cs_execution-claimed = abap_false.

    IF cs_execution-items IS INITIAL OR line_exists( cs_execution-items[ blocked = abap_true ] ).
      cs_execution-status = gc_failed.
      cs_execution-error = 'An empty or blocked operation cannot acquire a business claim'.
      RETURN.
    ENDIF.

    TRY.
        GET TIME STAMP FIELD lv_now.

        cs_execution-group_work-work_id = cl_system_uuid=>create_uuid_x16_static( ).
        cs_execution-group_work-mandt = sy-mandt.
        cs_execution-group_work-origin_key = |G:{ cs_execution-group_work-work_id }|.
        cs_execution-group_work-work_role = gc_group_role.
        cs_execution-group_work-file_id = cs_execution-file-file_id.
        cs_execution-group_work-phase = cs_execution-phase.
        cs_execution-group_work-work_type = cs_execution-operation.
        cs_execution-group_work-work_status = gc_running.
        cs_execution-group_work-created_at = lv_now.
        cs_execution-group_work-updated_at = lv_now.
        cs_execution-group_work-last_attempt_id = cl_system_uuid=>create_uuid_x16_static( ).

        LOOP AT cs_execution-items INTO DATA(ls_group).
          LOOP AT ls_group-contributions INTO DATA(ls_source).
            INSERT ls_source-orden INTO TABLE lt_orders.
          ENDLOOP.
        ENDLOOP.

        IF lt_orders IS INITIAL.
          cs_execution-error = 'No business orders exist in the requested operation'.
          cs_execution-status = gc_failed.
          RETURN.
        ENDIF.

        LOOP AT lt_orders INTO DATA(lv_order).

          CLEAR ls_claim.
          ls_claim-mandt = sy-mandt.
          ls_claim-work_id = cl_system_uuid=>create_uuid_x16_static( ).
          ls_claim-origin_key = |OC:{ lv_order }:{ cs_execution-phase }:{ cs_execution-operation }|.
          ls_claim-work_role = gc_source_role.
          ls_claim-parent_work_id = cs_execution-group_work-work_id.
          ls_claim-file_id = cs_execution-file-file_id.
          ls_claim-work_type = cs_execution-operation.
          ls_claim-orden = lv_order.
          ls_claim-phase = cs_execution-phase.
          ls_claim-work_status = gc_running.
          ls_claim-last_attempt_id = cs_execution-group_work-last_attempt_id.
          ls_claim-created_at = lv_now.
          ls_claim-updated_at = lv_now.
          APPEND ls_claim TO cs_execution-claims.
        ENDLOOP.

        APPEND cs_execution-group_work TO lt_rows.
        APPEND LINES OF cs_execution-claims TO lt_rows.

        INSERT /vwk/pl0toc_work FROM TABLE @lt_rows.
        IF sy-subrc <> 0.
          cs_execution-error = 'Another attempt already owns at least one order/phase/operation'.
        ENDIF.

        IF cs_execution-error IS NOT INITIAL.

          ROLLBACK WORK.
          cs_execution-status = gc_failed.
          RETURN.
        ENDIF.

        COMMIT WORK AND WAIT.
        IF sy-subrc <> 0.
          cs_execution-error = 'Durable operation claim commit is uncertain; no API was invoked'.
          cs_execution-status = gc_uncertain.
        ENDIF.

        IF cs_execution-error IS INITIAL.

          cs_execution-status = gc_running.
          cs_execution-claimed = abap_true.

          LOOP AT cs_execution-claims INTO ls_claim.
            INSERT ls_claim INTO TABLE gt_attempted_work.
          ENDLOOP.
        ENDIF.

      CATCH cx_root INTO DATA(lx_claim).
        ROLLBACK WORK.
        cs_execution-status = gc_failed.
        cs_execution-error = lx_claim->get_text( ).
    ENDTRY.
  ENDMETHOD.
  

  METHOD _registrar_resultado.

    " conservar pasos y documentos parciales; un fallo de trazabilidad no deshace documentos previos
    DATA: lt_work          TYPE tyt_source_work,
          lt_events        TYPE STANDARD TABLE OF /vwk/pl0toc_even WITH EMPTY KEY,
          lt_logs          TYPE STANDARD TABLE OF /vwk/pl0toc_log2 WITH EMPTY KEY,
          ls_event         TYPE /vwk/pl0toc_even,
          ls_log           TYPE /vwk/pl0toc_log2,
          lv_now           TYPE timestampl,
          lv_result        TYPE /vwk/pl0toc_even-resultado,
          ls_group         TYPE ty_grouped_position,
          lv_public_index  TYPE i,
          lt_trace_mapping TYPE tyt_delivery_mappings.

    TRY.
        IF iv_started = abap_false.
          APPEND LINES OF cs_execution-messages TO gs_result-api_messages.
        ENDIF.

        IF iv_started = abap_false AND ( cs_execution-delivery IS NOT INITIAL OR cs_execution-material_document IS NOT INITIAL
        OR cs_execution-transfer_order IS NOT INITIAL OR cs_execution-hu IS NOT INITIAL ).

          APPEND VALUE #(
          work_id = cs_execution-group_work-work_id
          phase = cs_execution-phase
          operation = cs_execution-operation
          step = cs_execution-step
          delivery = cs_execution-delivery
          material_document = cs_execution-material_document
          document_year = cs_execution-document_year
          transfer_order = cs_execution-transfer_order
          hu = cs_execution-hu
          status = cs_execution-status
          movement_committed = cs_execution-movement_committed
          step_committed = cs_execution-step_committed ) TO gs_result-documents.

          lv_public_index = lines( gs_result-documents ).
        ENDIF.
        GET TIME STAMP FIELD lv_now.

        IF iv_started = abap_true.
          cs_execution-step_committed = abap_false.
          CLEAR cs_execution-messages.
        ENDIF.

        lt_work = cs_execution-claims.

        IF cs_execution-claimed = abap_true.
          APPEND cs_execution-group_work TO lt_work.
        ENDIF.

        lv_result = COND #(
        WHEN iv_started = abap_true THEN 'I'
        WHEN cs_execution-status = gc_uncertain THEN 'U'
        WHEN cs_execution-status = gc_failed THEN 'E' ELSE 'S' ).

        READ TABLE cs_execution-messages INTO DATA(ls_message) WITH KEY type = 'E'.
        IF sy-subrc <> 0.
          READ TABLE cs_execution-messages INTO ls_message INDEX 1.
        ENDIF.
        LOOP AT lt_work ASSIGNING FIELD-SYMBOL(<ls_work>).
          <ls_work>-work_status = cs_execution-status.
          <ls_work>-updated_at = lv_now.

          IF iv_started = abap_true OR cs_execution-status = gc_failed OR cs_execution-status = gc_uncertain.
            <ls_work>-failed_step = cs_execution-step.

          ELSE.
            <ls_work>-last_ok_step = cs_execution-step.
            CLEAR <ls_work>-failed_step.
          ENDIF.

          IF cs_execution-status = gc_confirmed.
            <ls_work>-confirmed_at = lv_now.
          ENDIF.

          CLEAR ls_event.
          ls_event-mandt = sy-mandt.
          ls_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
          ls_event-run_id = gv_execution_run.
          ls_event-attempt_id = cs_execution-group_work-last_attempt_id.
          ls_event-file_id = cs_execution-file-file_id.
          ls_event-work_id = <ls_work>-work_id.
          ls_event-step = cs_execution-step.
          ls_event-resultado = lv_result.
          ls_event-created_at = lv_now.
          ls_event-user_name = sy-uname.
          ls_event-msgid = ls_message-id.
          ls_event-msgty = COND #( WHEN lv_result = 'E' OR lv_result = 'U' THEN 'E' WHEN iv_started = abap_true THEN 'I' ELSE 'S' ).
          ls_event-msgno = ls_message-number.
          ls_event-message_v1 = ls_message-message_v1.
          ls_event-message_v2 = ls_message-message_v2.
          ls_event-message_v3 = ls_message-message_v3.
          ls_event-message_v4 = ls_message-message_v4.

          ls_event-mensaje = COND #( WHEN cs_execution-error IS NOT INITIAL THEN cs_execution-error ELSE cs_execution-step ).

          ls_event-error_category = COND #( WHEN lv_result = 'E' OR lv_result = 'U' THEN 'TECH' ELSE space ).

          ls_event-document_type = COND #(
          WHEN cs_execution-step CP 'HU_*' AND cs_execution-hu IS NOT INITIAL THEN 'HU'
          WHEN ( cs_execution-step CP 'WM_*' OR cs_execution-step CP 'RELOC*' )
          AND cs_execution-transfer_order IS NOT INITIAL THEN 'WM_TO'
          WHEN cs_execution-delivery IS NOT INITIAL THEN 'DELIVERY' ELSE 'MATERIAL' ).

          ls_event-document_no = COND #(
          WHEN ls_event-document_type = 'HU' THEN cs_execution-hu
          WHEN ls_event-document_type = 'WM_TO' THEN CONV string( cs_execution-transfer_order )
          WHEN cs_execution-delivery IS NOT INITIAL THEN cs_execution-delivery ELSE cs_execution-material_document ).

          ls_event-document_year = COND #(
          WHEN ls_event-document_type = 'MATERIAL' THEN cs_execution-document_year ELSE space ).

          ls_event-almacen = gc_almacen.
          APPEND ls_event TO lt_events.

          IF <ls_work>-orden IS NOT INITIAL AND iv_started = abap_false
            AND ( cs_execution-delivery IS NOT INITIAL
              OR ( cs_execution-operation = gc_op_negativa AND cs_execution-material_document IS NOT INITIAL ) ).

            CLEAR ls_log.
            ls_log-entrega = COND #( WHEN cs_execution-delivery IS NOT INITIAL THEN cs_execution-delivery ELSE cs_execution-material_document ).
            ls_log-tipo = COND #( WHEN cs_execution-operation = gc_op_alta THEN 'A' WHEN cs_execution-operation = gc_op_negativa THEN 'N' ELSE 'D' ).
            ls_log-fase = cs_execution-step.
            ls_log-fecha = sy-datum.
            ls_log-hora = sy-uzeit.
            ls_log-orden = <ls_work>-orden.
            ls_log-msgid = ls_event-msgid.
            ls_log-msgty = ls_event-msgty.
            ls_log-msgno = ls_event-msgno.
            ls_log-message_v1 = ls_event-message_v1.
            ls_log-message_v2 = ls_event-message_v2.
            ls_log-message_v3 = ls_event-message_v3.
            ls_log-message_v4 = ls_event-message_v4.
            ls_log-mensaje = COND #( WHEN ls_message-message IS NOT INITIAL THEN ls_message-message ELSE ls_event-mensaje ).
            APPEND ls_log TO lt_logs.
          ENDIF.
        ENDLOOP.

        IF iv_started = abap_false
        AND cs_execution-step = gc_step_movement
        AND cs_execution-movement_committed = abap_true
        AND cs_execution-omissions IS NOT INITIAL
        AND ( cs_execution-delivery IS NOT INITIAL
        OR ( cs_execution-operation = gc_op_negativa AND cs_execution-material_document IS NOT INITIAL ) ).

          CLEAR ls_log.
          ls_log-entrega = COND #( WHEN cs_execution-delivery IS NOT INITIAL THEN cs_execution-delivery ELSE cs_execution-material_document ).
          ls_log-tipo = COND #( WHEN cs_execution-operation = gc_op_alta THEN 'A' WHEN cs_execution-operation = gc_op_negativa THEN 'N' ELSE 'D' ).
          ls_log-fase = gc_step_mard_skip.
          ls_log-fecha = sy-datum.
          ls_log-hora = sy-uzeit.
          ls_log-msgty = 'W'.
          ls_log-mensaje = |Materials omitted due TO missing OC MARD extension; { lines( cs_execution-omissions ) } order/material omissions. Details IN EVEN FOR this file/phase|.
          APPEND ls_log TO lt_logs.
        ENDIF.

        IF iv_started = abap_false.
          LOOP AT cs_execution-messages INTO ls_message.

            ls_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
            ls_event-work_id = cs_execution-group_work-work_id.
            ls_event-msgid = ls_message-id.
            ls_event-msgty = ls_message-type.
            ls_event-msgno = ls_message-number.
            ls_event-message_v1 = ls_message-message_v1.
            ls_event-message_v2 = ls_message-message_v2.
            ls_event-message_v3 = ls_message-message_v3.
            ls_event-message_v4 = ls_message-message_v4.
            ls_event-mensaje = ls_message-message.
            IF ls_message-id = 'L9' AND ls_message-number = '514'.
              ls_event-document_type = 'DELIVERY'.
              ls_event-document_no = ls_message-message_v1.
              CLEAR: ls_event-document_year, ls_event-document_item.
            ENDIF.
            APPEND ls_event TO lt_events.
          ENDLOOP.

          IF cs_execution-step = gc_step_movement AND cs_execution-movement_committed = abap_true
          AND cs_execution-delivery IS NOT INITIAL AND cs_execution-material_document IS NOT INITIAL.

            ls_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
            ls_event-work_id = cs_execution-group_work-work_id.
            ls_event-document_type = 'MATERIAL'.
            ls_event-document_no = cs_execution-material_document.
            ls_event-document_year = cs_execution-document_year.
            CLEAR ls_event-document_item.
            ls_event-resultado = 'S'.
            ls_event-mensaje = 'Confirmed material document returned alongside the delivery'.
            APPEND ls_event TO lt_events.
          ENDIF.

          IF ( cs_execution-step = gc_step_map AND cs_execution-error IS INITIAL )
          OR ( cs_execution-operation = gc_op_negativa AND cs_execution-step = gc_step_movement AND cs_execution-movement_committed = abap_true ).

            lt_trace_mapping = cs_execution-mapping.

            IF cs_execution-operation = gc_op_negativa.
              LOOP AT cs_execution-items INTO ls_group.
                APPEND VALUE #( group_index = sy-tabix ) TO lt_trace_mapping.
              ENDLOOP.
            ENDIF.

            LOOP AT lt_trace_mapping INTO DATA(ls_mapping).

              READ TABLE cs_execution-items INTO ls_group INDEX ls_mapping-group_index.
              LOOP AT ls_group-contributions INTO DATA(ls_contribution).
                LOOP AT ls_contribution-work_ids INTO DATA(lv_source_id).

                  CLEAR ls_event.
                  ls_event-mandt = sy-mandt.
                  ls_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
                  ls_event-run_id = gv_execution_run.
                  ls_event-attempt_id = cs_execution-group_work-last_attempt_id.
                  ls_event-file_id = cs_execution-file-file_id.
                  ls_event-work_id = lv_source_id.
                  ls_event-step = gc_step_trace.
                  ls_event-resultado = 'I'.
                  ls_event-created_at = lv_now.
                  ls_event-user_name = sy-uname.
                  ls_event-document_type = COND #( WHEN cs_execution-operation = gc_op_negativa THEN 'MATERIAL' ELSE 'DELIVERY' ).
                  ls_event-document_no = COND #( WHEN cs_execution-operation = gc_op_negativa THEN cs_execution-material_document ELSE cs_execution-delivery ).
                  ls_event-document_item = ls_mapping-item-posnr.
                  ls_event-almacen = ls_contribution-lgnum.
                  ls_event-message_v1 = ls_contribution-orden.
                  ls_event-message_v2 = |{ ls_contribution-menge } { ls_contribution-meins }|.
                  ls_event-message_v3 = ls_contribution-matnr_p.
                  ls_event-message_v4 = ls_contribution-lqnum.
                  ls_event-mensaje = |MAT={ ls_contribution-matnr } HU={ ls_contribution-lenum } BIN={ ls_contribution-lgtyp }/{ ls_contribution-lgpla } PLANT={ ls_contribution-werks } SLOC={ ls_contribution-lgort }|.

                  APPEND ls_event TO lt_events.
                ENDLOOP.
              ENDLOOP.
            ENDLOOP.
          ENDIF.
        ENDIF.

        IF cs_execution-claimed = abap_true.
          UPDATE /vwk/pl0toc_work FROM TABLE @lt_work.
          IF sy-subrc <> 0.
            cs_execution-fatal = abap_true.
          ENDIF.
        ENDIF.

        INSERT /vwk/pl0toc_even FROM TABLE @lt_events.
        IF sy-subrc <> 0.
          cs_execution-fatal = abap_true.
        ENDIF.

        IF lt_logs IS NOT INITIAL.
          MODIFY /vwk/pl0toc_log2 FROM TABLE @lt_logs.
          IF sy-subrc <> 0.
            cs_execution-fatal = abap_true.
          ENDIF.
        ENDIF.

        IF cs_execution-fatal = abap_true.

          ROLLBACK WORK.
          cs_execution-error = 'Mandatory execution checkpoint/log persistence failed; preserve document evidence for reconciliation'.
          cs_execution-status = gc_uncertain.

          IF lv_public_index > 0.
            READ TABLE gs_result-documents ASSIGNING FIELD-SYMBOL(<ls_public_document>) INDEX lv_public_index.
            <ls_public_document>-status = gc_uncertain.
          ENDIF.
          RETURN.
        ENDIF.

        COMMIT WORK AND WAIT.

        IF sy-subrc <> 0.
          cs_execution-fatal = abap_true.
          cs_execution-status = gc_uncertain.
          cs_execution-error = 'Execution checkpoint commit is uncertain'.
        ENDIF.

        IF lv_public_index > 0.

          READ TABLE gs_result-documents ASSIGNING <ls_public_document> INDEX lv_public_index.

          <ls_public_document>-journal_confirmed = xsdbool( cs_execution-fatal = abap_false ).
          IF cs_execution-fatal = abap_true.
            <ls_public_document>-status = gc_uncertain.
          ENDIF.
        ENDIF.

        IF cs_execution-fatal = abap_true.
          RETURN.
        ENDIF.

        IF cs_execution-claimed = abap_false. RETURN. ENDIF.
        LOOP AT lt_work INTO DATA(ls_work).
          IF ls_work-work_role = gc_group_role.
            cs_execution-group_work = ls_work.

          ELSE.
            MODIFY TABLE gt_attempted_work FROM ls_work.
            MODIFY cs_execution-claims FROM ls_work
            TRANSPORTING work_status
            last_ok_step
            failed_step
            updated_at
            confirmed_at
            WHERE work_id = ls_work-work_id.
          ENDIF.
        ENDLOOP.

      CATCH cx_root INTO DATA(lx_journal).

        ROLLBACK WORK.
        cs_execution-fatal = abap_true.
        cs_execution-status = gc_uncertain.
        cs_execution-error = |Mandatory checkpoint failed: { lx_journal->get_text( ) }|.

        IF lv_public_index > 0.

          READ TABLE gs_result-documents ASSIGNING <ls_public_document> INDEX lv_public_index.
          <ls_public_document>-status = gc_uncertain.
          CLEAR <ls_public_document>-journal_confirmed.
        ENDIF.
    ENDTRY.
  ENDMETHOD.

  METHOD _crear_movimiento.

    " Crear una sola vez; no confundir documento material con entrega L9/514.
    DATA: ls_header       TYPE bapi2017_gm_head_01,
          ls_code         TYPE bapi2017_gm_code,
          lt_items        TYPE STANDARD TABLE OF bapi2017_gm_item_create,
          ls_item         TYPE bapi2017_gm_item_create,
          lt_deliveries   TYPE SORTED TABLE OF vbeln_vl WITH UNIQUE KEY table_line,
          lv_delivery     TYPE vbeln_vl,
          lt_lips         TYPE STANDARD TABLE OF lips WITH EMPTY KEY,
          lt_used         TYPE SORTED TABLE OF lips-posnr WITH UNIQUE KEY table_line,
          ls_mapping      TYPE ty_delivery_mapping,
          lv_index        TYPE i,
          lv_length       TYPE i,
          lv_matches      TYPE i,
          lv_commit       TYPE sy-subrc,
          lv_file_c22     TYPE sysuuid_c22,
          lx_uuid         TYPE REF TO cx_uuid_error,
          lt_bapi_return  TYPE STANDARD TABLE OF bapiret2 WITH DEFAULT KEY,
          lt_receipt_keys TYPE HASHED TABLE OF ty_receipt_key WITH UNIQUE KEY matnr werks lgort meins quantity.

    cs_execution-step = gc_step_movement.
    me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

    IF cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.

    TRY.
        ls_header-pstng_date = sy-datum.
        ls_header-doc_date = sy-datum.
        ls_header-pr_uname = sy-uname.
        DESCRIBE FIELD ls_header-header_txt LENGTH lv_length IN CHARACTER MODE.

        IF strlen( cs_execution-file-original_name ) <= lv_length.
          ls_header-header_txt = cs_execution-file-original_name.
        ENDIF.
        " no truncar un UUID ni bloquear por texto.
        IF ls_header-header_txt IS INITIAL.
          TRY.
              cl_system_uuid=>convert_uuid_x16_static(
              EXPORTING
                uuid = cs_execution-file-file_id
              IMPORTING
                uuid_c22 = lv_file_c22 ).

              ls_header-header_txt = |F:{ lv_file_c22 }|.

            CATCH cx_uuid_error INTO lx_uuid.
              APPEND |OPTIONAL short file REFERENCE unavailable: { lx_uuid->get_text( ) }| TO gs_result-text_warnings.
          ENDTRY.
        ENDIF.

        ls_code-gm_code = gc_goods_movement_code.

        LOOP AT cs_execution-items INTO DATA(ls_group).

          CLEAR ls_item.
          ls_item-material_long = ls_group-posting-matnr.
          DESCRIBE FIELD ls_item-material LENGTH lv_length IN CHARACTER MODE.

          IF strlen( ls_group-posting-matnr ) <= lv_length.
            ls_item-material = ls_group-posting-matnr.
          ENDIF.

          ls_item-plant = ls_group-posting-werks.
          ls_item-stge_loc = ls_group-posting-lgort.
          ls_item-move_type = ls_group-posting-bwart.
          ls_item-entry_qnt = ls_group-posting-menge.

          IF ls_item-entry_qnt <> ls_group-posting-menge.
            cs_execution-status = gc_failed.
            cs_execution-error = 'BAPI quantity precision would change the reserved quantity'.

            me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
            RETURN.
          ENDIF.

          ls_item-entry_uom = ls_group-posting-meins.

          IF cs_execution-operation = gc_op_alta.
            " Las dimensiones de contabilización que LIPS no devuelve no pueden desambiguar posiciones.
            INSERT VALUE #(
            matnr = ls_group-posting-matnr
            werks = ls_group-posting-werks
            lgort = ls_group-posting-lgort
            meins = ls_group-posting-meins
            quantity = ls_group-posting-menge ) INTO TABLE lt_receipt_keys.

            IF sy-subrc <> 0.

              cs_execution-status = gc_failed.
              cs_execution-error = 'Receipt positions cannot be uniquely identified by delivery attributes; no delivery created'.
              me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
              RETURN.
            ENDIF.
          ENDIF.

          ls_item-costcenter = ls_group-posting-kostl.
          DESCRIBE FIELD ls_item-item_text LENGTH lv_length IN CHARACTER MODE.

          IF ls_group-posting-item_text IS NOT INITIAL AND strlen( ls_group-posting-item_text ) <= lv_length.
            ls_item-item_text = ls_group-posting-item_text.

          ELSE.
            IF lv_file_c22 IS INITIAL.
              TRY.
                  cl_system_uuid=>convert_uuid_x16_static(
                  EXPORTING uuid = cs_execution-file-file_id
                  IMPORTING uuid_c22 = lv_file_c22 ).

                CATCH cx_uuid_error INTO lx_uuid.
                  APPEND |OPTIONAL item REFERENCE unavailable: { lx_uuid->get_text( ) }| TO gs_result-text_warnings.
              ENDTRY.
            ENDIF.

            IF lv_file_c22 IS NOT INITIAL.
              ls_item-item_text = |F:{ lv_file_c22 }|.
            ENDIF.
          ENDIF.
          APPEND ls_item TO lt_items.
        ENDLOOP.

        CLEAR cs_execution-messages.
        REFRESH: lt_bapi_return.

        gs_result-logistics_executed = abap_true.

        CALL FUNCTION 'BAPI_GOODSMVT_CREATE'
          EXPORTING
            goodsmvt_header  = ls_header
            goodsmvt_code    = ls_code
          IMPORTING
            materialdocument = cs_execution-material_document
            matdocumentyear  = cs_execution-document_year
          TABLES
            goodsmvt_item    = lt_items
            return           = lt_bapi_return.

        cs_execution-messages = lt_bapi_return.

        LOOP AT cs_execution-messages INTO DATA(ls_return) WHERE id = 'L9' AND number = '514'.
          IF ls_return-message_v1 IS NOT INITIAL.
            IF strlen( condense( CONV string( ls_return-message_v1 ) ) ) > 10.
              cs_execution-error = 'Returned delivery identifier is longer than the verified VBELN type'.
              CONTINUE.
            ENDIF.

            lv_delivery = |{ ls_return-message_v1 ALPHA = IN }|.
            INSERT lv_delivery INTO TABLE lt_deliveries.
          ENDIF.
        ENDLOOP.

        IF cs_execution-error IS NOT INITIAL
        OR line_exists( cs_execution-messages[ type = 'E' ] )
        OR line_exists( cs_execution-messages[ type = 'A' ] )
        OR line_exists( cs_execution-messages[ type = 'X' ] )
        OR ( cs_execution-operation = gc_op_negativa AND cs_execution-material_document IS INITIAL )
        OR ( cs_execution-operation <> gc_op_negativa AND lines( lt_deliveries ) <> 1 ).

          ROLLBACK WORK.
          cs_execution-status = gc_failed.
          cs_execution-error = 'Goods-movement errors or missing/ambiguous delivery/material-document evidence; no blind creation retry'.

          me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
          RETURN.
        ENDIF.

        IF cs_execution-operation <> gc_op_negativa.
          READ TABLE lt_deliveries INTO cs_execution-delivery INDEX 1.
        ENDIF.

        COMMIT WORK AND WAIT.
        lv_commit = sy-subrc.

        IF lv_commit <> 0.
          cs_execution-status = gc_uncertain.
          cs_execution-error = 'Goods movement commit is uncertain; document creation must not be repeated'.

          me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
          RETURN.
        ENDIF.

        cs_execution-movement_committed = abap_true.
        cs_execution-step_committed = abap_true.
        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).

        IF cs_execution-fatal = abap_true OR cs_execution-operation = gc_op_negativa.
          RETURN.
        ENDIF.

        cs_execution-step = gc_step_map.

        me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

        IF cs_execution-fatal = abap_true.
          RETURN.
        ENDIF.

        SELECT * FROM lips
          WHERE vbeln = @cs_execution-delivery
          AND pstyv <> @gc_packing_item_category
          INTO TABLE @lt_lips.

        SORT lt_lips BY posnr.
        IF lines( lt_lips ) <> lines( cs_execution-items ).
          cs_execution-error = 'Actual delivery item count differs from planned posting count; preserve delivery for reconciliation'.

        ELSE.
          CLEAR: ls_group.

          LOOP AT cs_execution-items INTO ls_group.

            lv_index = sy-tabix.
            CLEAR: lv_matches, ls_mapping.

            LOOP AT lt_lips INTO DATA(ls_lips) WHERE matnr = ls_group-posting-matnr
            AND werks = ls_group-posting-werks
              AND lgort = ls_group-posting-lgort
            AND meins = ls_group-posting-meins
              AND lgmng = ls_group-posting-menge.

              IF line_exists( lt_used[ table_line = ls_lips-posnr ] ).
                CONTINUE.
              ENDIF.

              lv_matches += 1.

              IF ls_mapping-item-posnr IS INITIAL.
                ls_mapping-item = ls_lips.
              ENDIF.
            ENDLOOP.

*            IF lv_matches = 0 OR ( lv_matches > 1 AND NOT
*            ( cs_execution-operation = gc_op_alta AND ls_group-posting-fictitious = abap_true AND ls_group-posting-menge = 1 ) ).

            IF lv_matches <> 1.
              cs_execution-error = 'Delivery attributes/quantity have no unique correspondence; MATNR-only and +10 mapping are forbidden'.
              EXIT.
            ENDIF.

            ls_mapping-group_index = lv_index.
            INSERT ls_mapping-item-posnr INTO TABLE lt_used.
            APPEND ls_mapping TO cs_execution-mapping.
          ENDLOOP.
        ENDIF.

        IF cs_execution-error IS NOT INITIAL.
          cs_execution-status = gc_uncertain.
        ENDIF.

        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).

      CATCH cx_root INTO DATA(lx_movement).

        cs_execution-messages = lt_bapi_return.
        ROLLBACK WORK.
        cs_execution-status = gc_uncertain.
        cs_execution-error = lx_movement->get_text( ).

        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
    ENDTRY.

  ENDMETHOD.
  
  METHOD _guardar_textos.

    DATA: ls_header     TYPE thead,
          lt_lines      TYPE STANDARD TABLE OF tline WITH EMPTY KEY,
          ls_line       TYPE tline,
          lt_texts      TYPE tyt_order_text_lines,
          lv_offset     TYPE i,
          lv_length     TYPE i,
          lv_take       TYPE i,
          lv_subrc      TYPE sy-subrc,
          lv_pass       TYPE i,
          lv_pass_count TYPE i,
          lv_item_index TYPE i,
          lt_warnings   TYPE tyt_messages,
          lt_events     TYPE STANDARD TABLE OF /vwk/pl0toc_even WITH EMPTY KEY,
          ls_event      TYPE /vwk/pl0toc_even,
          lt_logs       TYPE STANDARD TABLE OF /vwk/pl0toc_log2 WITH EMPTY KEY,
          ls_log        TYPE /vwk/pl0toc_log2,
          lv_now        TYPE timestampl.

    IF cs_execution-delivery IS INITIAL.
      RETURN.
    ENDIF.

    lv_pass_count = lines( cs_execution-mapping ) + 1.

    DO lv_pass_count TIMES.
      lv_pass = sy-index.

      CLEAR: ls_header.
      REFRESH: lt_lines, lt_texts.

      ls_header-tdspras = sy-langu.

      IF lv_pass = 1.
        ls_header-tdobject = gc_text_head_object.
        ls_header-tdid = gv_header_text_id. "ZFIS
        ls_header-tdname = cs_execution-delivery.
        APPEND CONV string( cs_execution-file-original_name ) TO lt_texts.

      ELSE.
        lv_item_index = lv_pass - 1.
        READ TABLE cs_execution-mapping INTO DATA(ls_mapping) INDEX lv_item_index.
        READ TABLE cs_execution-items INTO DATA(ls_group) INDEX ls_mapping-group_index.

        ls_header-tdobject = gc_text_item_object.
        ls_header-tdid = gv_item_text_id.
        ls_header-tdname = |{ cs_execution-delivery }{ ls_mapping-item-posnr }|.
        lt_texts = ls_group-order_text_lines.
      ENDIF.

      IF ls_header-tdid IS INITIAL. CONTINUE. ENDIF.

      TRY.
          DESCRIBE FIELD ls_line-tdline LENGTH lv_length IN CHARACTER MODE.

          LOOP AT lt_texts INTO DATA(lv_text).
            lv_offset = 0.

            WHILE lv_offset < strlen( lv_text ).

              lv_take = nmin( val1 = lv_length val2 = strlen( lv_text ) - lv_offset ).
              CLEAR ls_line.
              ls_line-tdformat = '*'.
              ls_line-tdline = lv_text+lv_offset(lv_take).
              APPEND ls_line TO lt_lines.
              lv_offset = lv_offset + lv_take.
            ENDWHILE.
          ENDLOOP.

          IF lt_lines IS INITIAL.
            APPEND |OPTIONAL empty TEXT skipped FOR { ls_header-tdobject }/{ ls_header-tdname }; existing TEXT preserved| TO lt_warnings.
            CONTINUE.
          ENDIF.

          CALL FUNCTION 'SAVE_TEXT'
            EXPORTING
              header          = ls_header
              savemode_direct = abap_true
            TABLES
              lines           = lt_lines
            EXCEPTIONS
              error_message   = 1
              OTHERS          = 2.
          lv_subrc = sy-subrc.

          IF lv_subrc <> 0.
            APPEND |OPTIONAL TEXT failed FOR { ls_header-tdobject }/{ ls_header-tdname }| TO lt_warnings.
            ROLLBACK WORK.
            CONTINUE.
          ENDIF.

          COMMIT WORK AND WAIT.
          lv_subrc = sy-subrc.

          IF lv_subrc <> 0.
            APPEND |OPTIONAL TEXT COMMIT uncertain FOR { ls_header-tdobject }/{ ls_header-tdname }| TO lt_warnings.
          ENDIF.

        CATCH cx_root INTO DATA(lx_text).
          ROLLBACK WORK.
          APPEND |OPTIONAL TEXT exception FOR { ls_header-tdobject }/{ ls_header-tdname }: { lx_text->get_text( ) }| TO lt_warnings.
      ENDTRY.

    ENDDO.
    APPEND LINES OF lt_warnings TO gs_result-text_warnings.
    " La auditoría de avisos es de mejor esfuerzo; DONE conserva su auditoría obligatoria.
    TRY.
        GET TIME STAMP FIELD lv_now.

        LOOP AT lt_warnings INTO DATA(lv_warning).

          CLEAR: ls_event, ls_log.
          ls_event-mandt = sy-mandt.
          ls_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
          ls_event-run_id = gv_execution_run.
          ls_event-attempt_id = cs_execution-group_work-last_attempt_id.
          ls_event-work_id = cs_execution-group_work-work_id.
          ls_event-file_id = cs_execution-file-file_id.
          ls_event-step = gc_step_texts.
          ls_event-resultado = 'W'.
          ls_event-msgty = 'W'.
          ls_event-created_at = lv_now.
          ls_event-user_name = sy-uname.
          ls_event-document_type = 'DELIVERY'.
          ls_event-document_no = cs_execution-delivery.
          ls_event-mensaje = lv_warning.

          APPEND ls_event TO lt_events.

          ls_log-mandt = sy-mandt.
          ls_log-entrega = cs_execution-delivery.
          ls_log-tipo = COND #( WHEN cs_execution-operation = gc_op_alta THEN 'A' ELSE 'D' ).
          ls_log-fase = gc_step_texts.
          ls_log-fecha = sy-datum.
          ls_log-hora = sy-uzeit.
          ls_log-msgty = 'W'.
          ls_log-mensaje = lv_warning.

          APPEND ls_log TO lt_logs.
        ENDLOOP.

        IF lt_events IS NOT INITIAL.
          lv_subrc = 0.

          INSERT /vwk/pl0toc_even FROM TABLE @lt_events.
          lv_subrc = sy-subrc.

          IF lv_subrc = 0.
            MODIFY /vwk/pl0toc_log2 FROM TABLE @lt_logs.
            lv_subrc = sy-subrc.
          ENDIF.

          IF lv_subrc <> 0.
            ROLLBACK WORK.

          ELSE.
            COMMIT WORK AND WAIT.
            lv_subrc = sy-subrc.
          ENDIF.

          IF lv_subrc <> 0.
            APPEND 'Optional text warning audit failed or its commit is uncertain' TO gs_result-text_warnings.
          ENDIF.
        ENDIF.

      CATCH cx_root INTO lx_text.

        ROLLBACK WORK.
        APPEND |OPTIONAL TEXT warning audit unavailable: { lx_text->get_text( ) }| TO gs_result-text_warnings.
    ENDTRY.
  ENDMETHOD.
  
 METHOD _procesar_logistica.

   DATA: lt_venum        TYPE hum_venum_t.
*         lv_relocate     TYPE abap_bool,
*         lt_confirmation TYPE tyt_ot_confirmations.
   " coordinar HU, OT, contabilización y reubicación sin alterar sus confirmaciones.
   IF cs_execution-operation = gc_op_negativa.
     RETURN.
   ENDIF.

   IF cs_execution-delivery IS INITIAL OR cs_execution-mapping IS INITIAL.
     cs_execution-status = gc_uncertain.
     cs_execution-error = 'Logistics requires a correlated delivery; empty HU/quant snapshots must not be queried'.
     RETURN.
   ENDIF.

   TRY.

       IF cs_execution-operation = gc_op_alta.
         " JOB_ALTA: embalar, CON, contabilizar y sólo después crear la OT de entrada.

         me->_preparar_hus( IMPORTING et_venum = lt_venum CHANGING cs_execution = cs_execution ).
         IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
           RETURN.
         ENDIF.

         me->_contabilizar_entrega( EXPORTING it_venum = lt_venum CHANGING cs_execution = cs_execution ).

         IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
           RETURN.
         ENDIF.

*       me->_procesar_ot_entrega( IMPORTING ev_relocate = lv_relocate CHANGING ct_confirmation = lt_confirmation cs_execution = cs_execution ).
         me->_procesar_ot_entrega( CHANGING cs_execution = cs_execution ).

       ELSEIF cs_execution-operation = gc_op_baja OR cs_execution-operation = gc_op_baja_ficticia.
         " JOB_DESC: crear y confirmar OT, completar picking de embalajes y contabilizar.

         me->_procesar_ot_entrega( CHANGING cs_execution = cs_execution ).
         IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
           RETURN.
         ENDIF.

         me->_contabilizar_entrega( EXPORTING it_venum = lt_venum CHANGING cs_execution = cs_execution ).
       ENDIF.

*       IF cs_execution-operation = gc_op_alta AND lv_relocate = abap_true.
*         me->_reubicar_hus( CHANGING ct_confirmation = lt_confirmation cs_execution = cs_execution ).
*       ENDIF.

     CATCH cx_root INTO DATA(lx_logistics).

       ROLLBACK WORK.
       cs_execution-status = gc_uncertain.
       cs_execution-error = lx_logistics->get_text( ).
       me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
   ENDTRY.
 ENDMETHOD.
 
  METHOD _preparar_hus.
    DATA: ls_group           TYPE ty_grouped_position,
          ls_headerproposal  TYPE bapihuhdrproposal,
          ls_huheader        TYPE bapihuheader,
          lt_return          TYPE STANDARD TABLE OF bapiret2,
          lt_vekp            TYPE STANDARD TABLE OF vekp,
          lt_verko           TYPE STANDARD TABLE OF verko,
          ls_verko           TYPE verko,
          lt_verpo           TYPE STANDARD TABLE OF verpo,
          ls_verpo           TYPE verpo,
          ls_vbkok           TYPE vbkok,
          lt_prot            TYPE STANDARD TABLE OF prott,
          lv_error           TYPE xfeld,
          lv_vbtyp           TYPE likp-vbtyp,
          lv_subrc           TYPE sy-subrc,
          lv_commit          TYPE sy-subrc,
          lt_v51vp           TYPE vse_t_v51vp,
          ls_api_message     TYPE bapiret2,
          lv_error_item      TYPE xfeld,
          lv_error_pod       TYPE xfeld,
          lv_error_interface TYPE xfeld,
          lv_error_goods     TYPE xfeld,
          lv_error_check     TYPE xfeld,
          lv_error_partner   TYPE xfeld,
          lv_error_serial    TYPE xfeld,
          lv_pack_quantity   TYPE verpo-tmeng,
          lv_ot_quantity     TYPE l03b_delit-anfme.

    " crear, vincular y embalar las HU de altas
    TRY.

        LOOP AT cs_execution-mapping ASSIGNING FIELD-SYMBOL(<ls_mapping>).
          READ TABLE cs_execution-items INTO ls_group INDEX <ls_mapping>-group_index.
          IF sy-subrc <> 0 OR <ls_mapping>-item-posnr IS INITIAL OR ls_group-posting-menge <= 0
          OR ls_group-posting-meins <> 'ST' OR <ls_mapping>-item-meins <> ls_group-posting-meins
          OR <ls_mapping>-item-vrkme <> ls_group-posting-meins
          OR <ls_mapping>-item-lgmng <> ls_group-posting-menge OR <ls_mapping>-item-lfimg <> ls_group-posting-menge.
            cs_execution-error = 'Grouped receipt quantity or unit differs from the actual delivery position'.

            EXIT.
          ENDIF.

          lv_pack_quantity = EXACT #( <ls_mapping>-item-lfimg ).
          lv_ot_quantity = EXACT #( <ls_mapping>-item-lgmng ).

          IF lv_pack_quantity <> lv_ot_quantity.
            cs_execution-error = 'Receipt packing and transfer-order quantities differ'.
            EXIT.
          ENDIF.
        ENDLOOP.

      CATCH cx_sy_conversion_error.
        cs_execution-error = 'Receipt quantity cannot be represented exactly for packing or WM'.
    ENDTRY.

    IF cs_execution-error IS NOT INITIAL.

      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    LOOP AT cs_execution-mapping ASSIGNING <ls_mapping>.
      READ TABLE cs_execution-items INTO ls_group INDEX <ls_mapping>-group_index.

      cs_execution-step = gc_step_hu_create.
      CLEAR cs_execution-hu.

      me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).
      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.

      CLEAR: ls_headerproposal, ls_huheader.
      REFRESH:lt_return.

      ls_headerproposal-hu_status_init = 'B'.
      ls_headerproposal-pack_mat = gc_pack_material.
      ls_headerproposal-plant = ls_group-posting-werks.
      ls_headerproposal-stge_loc = ls_group-posting-lgort.

      CALL FUNCTION 'BAPI_HU_CREATE'
        EXPORTING
          headerproposal = ls_headerproposal
        IMPORTING
          huheader       = ls_huheader
          hukey          = cs_execution-hu
        TABLES
          return         = lt_return.

      cs_execution-messages = lt_return.

      IF cs_execution-hu IS INITIAL OR line_exists( lt_return[ type = 'E' ] )
      OR line_exists( lt_return[ type = 'A' ] ) OR line_exists( lt_return[ type = 'X' ] ).
        cs_execution-messages = lt_return.
        cs_execution-error = 'HU creation failed; the delivery remains recorded and HU creation is not repeated'.
        EXIT.
      ENDIF.

      COMMIT WORK AND WAIT.
      lv_commit = sy-subrc.

      IF lv_commit <> 0.
        cs_execution-error = 'HU creation commit is uncertain'.
        EXIT.
      ENDIF.

      cs_execution-step_committed = abap_true.
      <ls_mapping>-hu = cs_execution-hu.

      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).

      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.

      cs_execution-step = gc_step_hu_link.

      me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.

      ls_huheader-pack_mat_object = gc_hu_inbound.
      ls_huheader-pack_mat_obj_key = cs_execution-delivery.
      ls_huheader-item_categ = gc_packing_item_category.

      REFRESH lt_return.

      CALL FUNCTION 'BAPI_HU_CHANGE_HEADER'
        EXPORTING
          hukey     = cs_execution-hu
          huchanged = ls_huheader
        IMPORTING
          huheader  = ls_huheader
        TABLES
          return    = lt_return.

      cs_execution-messages = lt_return.

      IF line_exists( lt_return[ type = 'E' ] ) OR line_exists( lt_return[ type = 'A' ] ) OR line_exists( lt_return[ type = 'X' ] ).
        cs_execution-messages = lt_return.
        cs_execution-error = 'Created HU could not be linked to the delivery'.
        EXIT.
      ENDIF.

      COMMIT WORK AND WAIT.
      lv_commit = sy-subrc.

      IF lv_commit <> 0.
        cs_execution-error = 'HU link commit is uncertain'.
        EXIT.
      ENDIF.

      cs_execution-step_committed = abap_true.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).

      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.
    ENDLOOP.

    IF cs_execution-error IS NOT INITIAL.

      ROLLBACK WORK.
      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    cs_execution-step = gc_step_pack.
    me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

    IF cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.

    SELECT * FROM vekp
      FOR ALL ENTRIES IN @cs_execution-mapping
    WHERE exidv = @cs_execution-mapping-hu
      INTO TABLE @lt_vekp.

    SELECT SINGLE vbtyp FROM likp
      WHERE vbeln = @cs_execution-delivery
      INTO @lv_vbtyp.

    IF lines( lt_vekp ) <> lines( cs_execution-mapping ) OR lv_vbtyp IS INITIAL.
      cs_execution-error = 'Created HU/delivery snapshot is incomplete'.

    ELSE.

      LOOP AT cs_execution-mapping ASSIGNING <ls_mapping>.

        READ TABLE lt_vekp INTO DATA(ls_vekp) WITH KEY exidv = <ls_mapping>-hu.
        IF sy-subrc <> 0.
          cs_execution-error = 'Created HU is not visible in the delivery snapshot'.
          EXIT.
        ENDIF.

        CLEAR: ls_verko, ls_verpo.
        MOVE-CORRESPONDING ls_vekp TO ls_verko.
        ls_verko-object = gc_hu_inbound.
        ls_verko-objkey = cs_execution-delivery.
        ls_verko-ernam = sy-uname.

        APPEND ls_verko TO lt_verko.

        ls_verpo-exidv_ob = ls_vekp-exidv.
        ls_verpo-venum_ob = ls_vekp-venum.
        ls_verpo-velin = '1'.
        ls_verpo-vbeln = cs_execution-delivery.
        ls_verpo-posnr = <ls_mapping>-item-posnr.
        ls_verpo-rfbel = cs_execution-delivery.
        ls_verpo-rfpos = <ls_mapping>-item-posnr.
        ls_verpo-matnr = <ls_mapping>-item-matnr.
        ls_verpo-werks = <ls_mapping>-item-werks.
        ls_verpo-lgort = <ls_mapping>-item-lgort.
        ls_verpo-charg = <ls_mapping>-item-charg.
        ls_verpo-tmeng = EXACT #( <ls_mapping>-item-lfimg ).
        ls_verpo-vrkme = <ls_mapping>-item-vrkme.

        APPEND ls_verpo TO lt_verpo.
        APPEND ls_vekp-venum TO et_venum.
      ENDLOOP.
    ENDIF.

    IF cs_execution-error IS INITIAL.
      CLEAR: ls_vbkok, lv_error, lv_error_item, lv_error_pod, lv_error_interface,
      lv_error_goods, lv_error_check, lv_error_partner, lv_error_serial.
      REFRESH: lt_prot.

      ls_vbkok-vbeln = cs_execution-delivery.
      ls_vbkok-vbeln_vl = cs_execution-delivery.
      ls_vbkok-vbtyp_vl = lv_vbtyp.

      CALL FUNCTION 'HU_PACKING_REFRESH'.
      CALL FUNCTION 'HU_READ_DELIVERY_AND_INIT'
        EXPORTING
          if_delivery = cs_execution-delivery
          if_lock     = abap_true
        TABLES
          et_v51vp    = lt_v51vp
        EXCEPTIONS
          OTHERS      = 1.
      lv_subrc = sy-subrc.

      IF lv_subrc <> 0.
        CLEAR ls_api_message.
        ls_api_message-id = sy-msgid.
        ls_api_message-type = sy-msgty.
        ls_api_message-number = sy-msgno.
        ls_api_message-message_v1 = sy-msgv1.
        ls_api_message-message_v2 = sy-msgv2.
        ls_api_message-message_v3 = sy-msgv3.
        ls_api_message-message_v4 = sy-msgv4.

        IF ls_api_message-id IS NOT INITIAL.
          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.

        ELSE.
          ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
        ENDIF.
        APPEND ls_api_message TO cs_execution-messages.
      ENDIF.

      IF lv_subrc = 0.
        CALL FUNCTION 'WS_DELIVERY_UPDATE_2'
          EXPORTING
            vbkok_wa                  = ls_vbkok
            delivery                  = cs_execution-delivery
            synchron                  = abap_true
            commit                    = abap_false
            if_error_messages_send    = abap_false
          IMPORTING
            ef_error_any              = lv_error
            ef_error_in_item_deletion = lv_error_item
            ef_error_in_pod_update    = lv_error_pod
            ef_error_in_interface     = lv_error_interface
            ef_error_in_goods_issue   = lv_error_goods
            ef_error_in_final_check   = lv_error_check
            ef_error_partner_update   = lv_error_partner
            ef_error_sernr_update     = lv_error_serial
          TABLES
            verko_tab                 = lt_verko
            verpo_tab                 = lt_verpo
            prot                      = lt_prot
          EXCEPTIONS
            error_message             = 1
            OTHERS                    = 2.

        lv_subrc = sy-subrc.

        IF lv_subrc <> 0.
          CLEAR ls_api_message.
          ls_api_message-id = sy-msgid.
          ls_api_message-type = sy-msgty.
          ls_api_message-number = sy-msgno.
          ls_api_message-message_v1 = sy-msgv1.
          ls_api_message-message_v2 = sy-msgv2.
          ls_api_message-message_v3 = sy-msgv3.
          ls_api_message-message_v4 = sy-msgv4.

          IF ls_api_message-id IS NOT INITIAL.
            MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
            WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
            INTO ls_api_message-message.

          ELSE.
            ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
          ENDIF.

          APPEND ls_api_message TO cs_execution-messages.
        ENDIF.
      ENDIF.

      LOOP AT lt_prot INTO DATA(ls_protocol).
        CLEAR ls_api_message.
        ls_api_message-id = ls_protocol-msgid.
        ls_api_message-type = ls_protocol-msgty.
        ls_api_message-number = ls_protocol-msgno.
        ls_api_message-message_v1 = ls_protocol-msgv1.
        ls_api_message-message_v2 = ls_protocol-msgv2.
        ls_api_message-message_v3 = ls_protocol-msgv3.
        ls_api_message-message_v4 = ls_protocol-msgv4.

        IF ls_api_message-id IS NOT INITIAL.
          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.

        ELSE.
          ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
        ENDIF.

        APPEND ls_api_message TO cs_execution-messages.
      ENDLOOP.

      IF lv_subrc <> 0 OR lv_error = abap_true OR lv_error_item = abap_true OR lv_error_pod = abap_true
      OR lv_error_interface = abap_true OR lv_error_goods = abap_true OR lv_error_check = abap_true
      OR lv_error_partner = abap_true OR lv_error_serial = abap_true OR line_exists( lt_prot[ msgty = 'E' ] )
      OR line_exists( lt_prot[ msgty = 'A' ] ) OR line_exists( lt_prot[ msgty = 'X' ] ).
        cs_execution-error = 'Delivery packing rejected the actual item/HU mapping'.
      ENDIF.
    ENDIF.

    IF cs_execution-error IS NOT INITIAL.

      ROLLBACK WORK.
      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    COMMIT WORK AND WAIT.
    lv_commit = sy-subrc.

    IF lv_commit <> 0.
      cs_execution-status = gc_uncertain.
      cs_execution-error = 'Delivery packing commit is uncertain'.

    ELSE.
      cs_execution-step_committed = abap_true.
    ENDIF.

    me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
    IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.
  ENDMETHOD.

  METHOD _procesar_ot_entrega.

    DATA: ls_group        TYPE ty_grouped_position,
          ls_raw          TYPE ty_plan_position,
          lt_delit        TYPE l03b_delit_t,
          ls_delit        TYPE LINE OF l03b_delit_t,
          lt_ltak         TYPE STANDARD TABLE OF ltak_vb WITH DEFAULT KEY,
          lt_ltap         TYPE STANDARD TABLE OF ltap_vb WITH DEFAULT KEY,
          lt_messages     TYPE STANDARD TABLE OF wmgrp_msg,
          lt_tos          TYPE SORTED TABLE OF tanum WITH UNIQUE KEY table_line,
          lv_to           TYPE tanum,
          lv_subrc        TYPE sy-subrc,
          lv_commit       TYPE sy-subrc,
          lv_direct       TYPE abap_bool,
          lv_destination  TYPE lgpla,
          ls_api_message  TYPE bapiret2,
          lt_confirmation TYPE STANDARD TABLE OF ltap_conf WITH DEFAULT KEY,
          lt_sources      TYPE STANDARD TABLE OF ty_source_request WITH EMPTY KEY
      WITH UNIQUE HASHED KEY origin COMPONENTS posnr altme vltyp vlpla vlenr lqnum,
          ls_source       TYPE ty_source_request.

    FIELD-SYMBOLS: <ls_mapping> TYPE ty_delivery_mapping.
    " crear y confirmar la OT de entrega compartida por altas y bajas

    IF cs_execution-operation = gc_op_alta.
      _mover_alta( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    cs_execution-step = gc_step_to_create.

    CLEAR cs_execution-transfer_order.

    cs_execution-step_committed = abap_false.
    me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

    IF cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.

    TRY.

        IF cs_execution-operation = gc_op_baja OR cs_execution-operation = gc_op_baja_ficticia.

          LOOP AT cs_execution-mapping ASSIGNING <ls_mapping>.

            READ TABLE cs_execution-items INTO ls_group INDEX <ls_mapping>-group_index.

            IF sy-subrc <> 0 OR <ls_mapping>-item-posnr IS INITIAL OR ls_group-contributions IS INITIAL.
              cs_execution-error = 'Outbound transfer-order position has no planned stock origin'.
              EXIT.
            ENDIF.

            LOOP AT ls_group-contributions INTO ls_raw.

              IF ls_raw-lqnum IS INITIAL OR ls_raw-lgtyp IS INITIAL OR ls_raw-lgpla IS INITIAL
              OR ls_raw-lenum IS INITIAL OR ls_raw-meins IS INITIAL OR ls_raw-menge <= 0.

                cs_execution-error = 'Outbound transfer-order stock origin or quantity is incomplete'.
                EXIT.
              ENDIF.


              READ TABLE lt_sources ASSIGNING FIELD-SYMBOL(<ls_source>) WITH TABLE KEY origin
              COMPONENTS posnr = <ls_mapping>-item-posnr altme = ls_raw-meins vltyp = ls_raw-lgtyp
              vlpla = ls_raw-lgpla vlenr = ls_raw-lenum lqnum = ls_raw-lqnum.

              IF sy-subrc = 0.
                <ls_source>-quantity += ls_raw-menge.
              ELSE.
                APPEND VALUE #(
                posnr = <ls_mapping>-item-posnr
                altme = ls_raw-meins
                vltyp = ls_raw-lgtyp
                vlpla = ls_raw-lgpla
                vlenr = ls_raw-lenum
                lqnum = ls_raw-lqnum
                quantity = ls_raw-menge ) TO lt_sources.
              ENDIF.
            ENDLOOP.

            IF cs_execution-error IS NOT INITIAL.
              EXIT.
            ENDIF.
          ENDLOOP.

          IF cs_execution-error IS INITIAL.
            LOOP AT lt_sources INTO ls_source.
              CLEAR ls_delit.
              MOVE-CORRESPONDING ls_source TO ls_delit.
              ls_delit-anfme = EXACT #( ls_source-quantity ).
              APPEND ls_delit TO lt_delit.
            ENDLOOP.
          ENDIF.

*        ELSEIF cs_execution-operation = gc_op_alta.
*          " el destino corresponde a la posición real y su HU
*          LOOP AT cs_execution-mapping ASSIGNING <ls_mapping>.
*
*            READ TABLE cs_execution-items INTO ls_group INDEX <ls_mapping>-group_index.
*            IF sy-subrc <> 0 OR <ls_mapping>-item-posnr IS INITIAL OR <ls_mapping>-hu IS INITIAL
*            OR ls_group-posting-lgtyp <> gc_final_storage OR ls_group-posting-lgpla IS INITIAL
*            OR ls_group-posting-menge <= 0 OR ls_group-posting-meins IS INITIAL.
*              cs_execution-error = 'Inbound transfer-order destination/HU or quantity is incomplete'.
*              EXIT.
*            ENDIF.
*
*            CLEAR ls_delit.
*            ls_delit-posnr = <ls_mapping>-item-posnr.
*            ls_delit-anfme = EXACT #( ls_group-posting-menge ).
*            ls_delit-altme = ls_group-posting-meins.
*            ls_delit-letyp = gc_receipt_unit_type.
*            ls_delit-nltyp = gc_final_storage.
*            ls_delit-nlpla = ls_group-posting-lgpla.
*            ls_delit-nlenr = <ls_mapping>-hu.
*            APPEND ls_delit TO lt_delit.
*          ENDLOOP.
        ENDIF.

      CATCH cx_sy_conversion_error.
        cs_execution-error = 'Transfer-order quantity cannot be represented exactly'.
    ENDTRY.

    IF lt_delit IS INITIAL AND cs_execution-error IS INITIAL.
      cs_execution-error = 'No verified delivery-item requests for transfer-order creation'.
    ENDIF.

    IF cs_execution-error IS NOT INITIAL.
      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    DO 2 TIMES.
      CLEAR: cs_execution-transfer_order.
      REFRESH:  lt_ltak, lt_ltap, lt_messages.

      CALL FUNCTION 'L_TO_CREATE_DN'
        EXPORTING
          i_lgnum       = gc_almacen
          i_vbeln       = cs_execution-delivery
          i_commit_work = abap_false
          it_delit      = lt_delit
        IMPORTING
          e_tanum       = cs_execution-transfer_order
        TABLES
          t_ltak        = lt_ltak
          t_ltap_vb     = lt_ltap
          t_wmgrp_msg   = lt_messages
        EXCEPTIONS
          foreign_lock  = 1
          error_message = 2
          OTHERS        = 3.

      lv_subrc = sy-subrc.

      IF lv_subrc <> 0.
        CLEAR ls_api_message.
        ls_api_message-id = sy-msgid.
        ls_api_message-type = sy-msgty.
        ls_api_message-number = sy-msgno.
        ls_api_message-message_v1 = sy-msgv1.
        ls_api_message-message_v2 = sy-msgv2.
        ls_api_message-message_v3 = sy-msgv3.
        ls_api_message-message_v4 = sy-msgv4.

        IF ls_api_message-id IS NOT INITIAL.
          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.

        ELSE.
          ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
        ENDIF.

        APPEND ls_api_message TO cs_execution-messages.
      ENDIF.

      IF lv_subrc <> 1 OR cs_execution-transfer_order IS NOT INITIAL OR lt_ltak IS NOT INITIAL.
        EXIT.
      ENDIF.

      ROLLBACK WORK.
    ENDDO.

    IF lv_subrc <> 0 OR ( cs_execution-transfer_order IS INITIAL AND lt_ltak IS INITIAL ) OR lt_ltap IS INITIAL.
      cs_execution-error = 'Delivery transfer-order creation failed or returned no verifiable items'.
    ENDIF.

*    IF cs_execution-operation = gc_op_alta AND cs_execution-error IS INITIAL.
*
**      lv_destination = COND #( WHEN cs_execution-phase = gc_phase_cha THEN 'R800' ELSE 'L900' ).
*
*      LOOP AT lt_ltap INTO DATA(ls_ltap).
*
*        IF NOT line_exists( lt_delit[ nlenr = ls_ltap-nlenr nltyp = ls_ltap-nltyp nlpla = ls_ltap-nlpla ] ).
*          cs_execution-error = 'Inbound transfer order differs from the planned HU/FOC destination'.
*          EXIT.
*        ENDIF.
*      ENDLOOP.
*
*      LOOP AT lt_delit INTO ls_delit.
*        IF NOT line_exists( lt_ltap[ nlenr = ls_delit-nlenr nltyp = ls_delit-nltyp nlpla = ls_delit-nlpla ] ).
*          cs_execution-error = 'Inbound transfer order does not contain every planned HU/FOC destination'.
*          EXIT.
*        ENDIF.
*      ENDLOOP.
*    ENDIF.

    IF cs_execution-error IS NOT INITIAL.

      ROLLBACK WORK.
      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    IF cs_execution-transfer_order IS NOT INITIAL.
      INSERT cs_execution-transfer_order INTO TABLE lt_tos.
    ENDIF.

    LOOP AT lt_ltak INTO DATA(ls_ltak).
      INSERT ls_ltak-tanum INTO TABLE lt_tos.
    ENDLOOP.

    COMMIT WORK AND WAIT. lv_commit = sy-subrc.

    IF lv_commit <> 0.
      cs_execution-status = gc_uncertain.
      cs_execution-error = 'Transfer-order creation commit is uncertain'.

    ELSE.
      cs_execution-step_committed = abap_true.
    ENDIF.

    IF lv_commit = 0.

      LOOP AT lt_tos INTO lv_to WHERE table_line IS NOT INITIAL.
        cs_execution-transfer_order = lv_to.
        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
        IF cs_execution-fatal = abap_true.
          RETURN.
        ENDIF.
      ENDLOOP.

    ELSE.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
    ENDIF.

    IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.
    IF cs_execution-operation = gc_op_alta.
      RETURN.
    ENDIF.

    LOOP AT lt_tos INTO lv_to WHERE table_line IS NOT INITIAL.

      cs_execution-step = gc_step_to_confirm.
      cs_execution-step_committed = abap_false.
      cs_execution-transfer_order = lv_to.
      me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.

      DO 2 TIMES.

        CALL FUNCTION 'L_TO_CONFIRM'
          EXPORTING
            i_lgnum       = gc_almacen
            i_tanum       = lv_to
            i_squit       = abap_true
            i_commit_work = abap_false
          TABLES
            t_ltap_conf   = lt_confirmation
          EXCEPTIONS
            foreign_lock  = 1
            error_message = 2
            OTHERS        = 3.
        lv_subrc = sy-subrc.

        IF lv_subrc <> 0.
          CLEAR ls_api_message.
          ls_api_message-id = sy-msgid.
          ls_api_message-type = sy-msgty.
          ls_api_message-number = sy-msgno.
          ls_api_message-message_v1 = sy-msgv1.
          ls_api_message-message_v2 = sy-msgv2.
          ls_api_message-message_v3 = sy-msgv3.
          ls_api_message-message_v4 = sy-msgv4.

          IF ls_api_message-id IS NOT INITIAL.
            MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
            WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
            INTO ls_api_message-message.

          ELSE.
            ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
          ENDIF.

          APPEND ls_api_message TO cs_execution-messages.
        ENDIF.

        IF lv_subrc <> 1.
          EXIT.
        ENDIF.

        ROLLBACK WORK.
      ENDDO.

      IF lv_subrc <> 0.

        ROLLBACK WORK.
        cs_execution-error = 'Transfer-order confirmation failed; committed transfer order is preserved'.
        cs_execution-status = gc_uncertain.

      ELSE.

        COMMIT WORK AND WAIT.
        lv_commit = sy-subrc.

        IF lv_commit <> 0.
          cs_execution-status = gc_uncertain.
          cs_execution-error = 'Transfer-order confirmation commit is uncertain'.

        ELSE.
          cs_execution-step_committed = abap_true.
        ENDIF.
      ENDIF.

      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
  
  METHOD _mover_alta.
    DATA: lt_destinations   TYPE SORTED TABLE OF ty_su_destination WITH UNIQUE KEY lenum,
          ls_destination    TYPE ty_su_destination,
          ls_api_message    TYPE bapiret2,
          lv_subrc          TYPE sy-subrc,
          lv_commit         TYPE sy-subrc,
          lv_post_confirmed TYPE abap_bool.


    lv_post_confirmed = xsdbool( cs_execution-step = gc_step_post AND cs_execution-step_committed = abap_true ).
    cs_execution-step = gc_step_to_create.

    CLEAR: cs_execution-transfer_order, cs_execution-step_committed.

    IF lv_post_confirmed = abap_false OR cs_execution-delivery IS INITIAL.
      cs_execution-error = 'Inbound storage-unit transfer requires a confirmed delivery posting'.
    ELSE.

      LOOP AT cs_execution-mapping ASSIGNING FIELD-SYMBOL(<ls_mapping>).
        READ TABLE cs_execution-items INTO DATA(ls_group) INDEX <ls_mapping>-group_index.

        IF sy-subrc <> 0 OR <ls_mapping>-item-posnr IS INITIAL OR <ls_mapping>-hu IS INITIAL
        OR ls_group-posting-lgtyp <> gc_final_storage OR ls_group-posting-lgpla IS INITIAL.

          cs_execution-error = 'Inbound storage-unit transfer destination or HU is incomplete'.
          EXIT.
        ENDIF.

        ls_destination-lenum = <ls_mapping>-hu.
        ls_destination-nlpla = ls_group-posting-lgpla.

        READ TABLE lt_destinations ASSIGNING FIELD-SYMBOL(<ls_existing>)
        WITH TABLE KEY lenum = ls_destination-lenum.

        IF sy-subrc <> 0.

          INSERT ls_destination INTO TABLE lt_destinations.

        ELSEIF <ls_existing>-nlpla <> ls_destination-nlpla.

          cs_execution-error = |Conflicting inbound storage-UNIT destinations FOR HU { ls_destination-lenum }|.
          EXIT.
        ENDIF.
      ENDLOOP.

      IF cs_execution-error IS INITIAL AND lt_destinations IS INITIAL.
        cs_execution-error = 'No storage units were mapped for inbound transfer-order creation'.
      ENDIF.
    ENDIF.

    IF cs_execution-error IS NOT INITIAL.
      cs_execution-status = gc_uncertain.
      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      RETURN.
    ENDIF.

    LOOP AT lt_destinations INTO ls_destination.
      CLEAR cs_execution-transfer_order.
      cs_execution-hu = ls_destination-lenum.

      me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).
      IF cs_execution-fatal = abap_true. RETURN. ENDIF.

        CALL FUNCTION 'L_TO_CREATE_MOVE_SU'
          EXPORTING
            i_lenum       = ls_destination-lenum
            i_bwlvs       = gc_receipt_su_movement
            i_nltyp       = gc_final_storage
            i_nlpla       = ls_destination-nlpla
            i_commit_work = abap_false
            i_bname       = sy-uname
          IMPORTING
            e_tanum       = cs_execution-transfer_order
          EXCEPTIONS
            error_message = 1
            OTHERS        = 2.

        lv_subrc = sy-subrc.

        IF lv_subrc <> 0 AND sy-msgid IS NOT INITIAL.
          CLEAR ls_api_message.
          ls_api_message-id = sy-msgid.
          ls_api_message-type = sy-msgty.
          ls_api_message-number = sy-msgno.
          ls_api_message-message_v1 = sy-msgv1.
          ls_api_message-message_v2 = sy-msgv2.
          ls_api_message-message_v3 = sy-msgv3.
          ls_api_message-message_v4 = sy-msgv4.

          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.
          APPEND ls_api_message TO cs_execution-messages.
        ENDIF.

      IF lv_subrc <> 0 OR cs_execution-transfer_order IS INITIAL.

          ROLLBACK WORK.
        cs_execution-status = gc_uncertain.
        cs_execution-error = |Inbound TRANSFER ORDER failed OR returned NO NUMBER FOR HU { ls_destination-lenum } (RETURN { lv_subrc })|.

      ELSE.
        " Guardar y registrar la OT de esta HU antes de procesar la siguiente

          COMMIT WORK AND WAIT. lv_commit = sy-subrc.
        IF lv_commit <> 0.
          cs_execution-status = gc_uncertain.
          cs_execution-error = |Inbound TRANSFER-ORDER COMMIT IS uncertain FOR HU { ls_destination-lenum }|.
        ELSE.
          cs_execution-step_committed = abap_true.
        ENDIF.
      ENDIF.

      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
        RETURN.
        ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD _contabilizar_entrega.

    DATA: ls_vbkok               TYPE vbkok,
          lt_prot                TYPE STANDARD TABLE OF prott,
          lv_error               TYPE xfeld,
          lv_subrc               TYPE sy-subrc,
          lv_commit              TYPE sy-subrc,
          lv_complete            TYPE abap_bool,
          lt_hu_header           TYPE hum_hu_header_t,
          lt_hu_items            TYPE hum_hu_item_t,
          lt_hu_messages         TYPE huitem_messages_t,
          lt_picking             TYPE STANDARD TABLE OF vbpok,
          ls_picking             TYPE vbpok,
          ls_api_message         TYPE bapiret2,
          lv_error_item          TYPE xfeld,
          lv_error_pod           TYPE xfeld,
          lv_error_interface     TYPE xfeld,
          lv_error_goods         TYPE xfeld,
          lv_error_check         TYPE xfeld,
          lv_error_partner       TYPE xfeld,
          lv_error_serial        TYPE xfeld,
          lt_packing             TYPE STANDARD TABLE OF lips WITH EMPTY KEY,
          lt_storage             TYPE STANDARD TABLE OF vbpok,
          lt_storage_prot        TYPE STANDARD TABLE OF prott,
          ls_storage             TYPE vbpok,
          lv_pack_picking        TYPE abap_bool,
          lv_post_update_picking TYPE abap_bool,
          ls_protocol            TYPE prott,
          lt_ready_positions     TYPE SORTED TABLE OF lips-posnr WITH UNIQUE KEY table_line,
          lt_ready_items         TYPE HASHED TABLE OF ty_ready_item WITH UNIQUE KEY posnr,
          lt_ready_pending       TYPE STANDARD TABLE OF ty_ready_item WITH EMPTY KEY,
          lt_existing_201        TYPE STANDARD TABLE OF ty_existing_201 WITH EMPTY KEY,
          lv_ready_wbstk         TYPE likp-wbstk,
          lv_ready_start         TYPE timestampl,
          lv_ready_now           TYPE timestampl,
          lv_ready_wait_at       TYPE timestampl,
          lv_ready_elapsed       TYPE decfloat34,
          lv_ready_waited        TYPE decfloat34,
          lv_ready_saved_run     TYPE guid_16,
          lv_run_waited          TYPE decfloat34,
          lv_run_budget_read     TYPE abap_bool.


    CONSTANTS: lc_ready_step     TYPE /vwk/pl0toc_log2-fase VALUE 'PRE_POST',
               lc_ready_interval TYPE i VALUE 2,
               lc_ready_limit    TYPE i VALUE 30,
               lc_run_wait_limit TYPE i VALUE 60,
               lc_ready_memory   TYPE c LENGTH 24 VALUE '/VWK/OC_POST_READY'.

    IF cs_execution-operation = gc_op_alta.
      cs_execution-step = gc_step_pack_storage.
      cs_execution-step_committed = abap_false.

      me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

      IF cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.

      SELECT * FROM lips
        WHERE vbeln = @cs_execution-delivery
      AND pstyv = @gc_packing_item_category
        INTO TABLE @lt_packing.

      IF lt_packing IS INITIAL.
        cs_execution-error = 'Inbound packaging positions ZELP are missing; accounting was not attempted'.
      ELSE.

        LOOP AT lt_packing INTO DATA(ls_packing).
          IF ls_packing-vbeln <> cs_execution-delivery
            OR ls_packing-pstyv <> gc_packing_item_category
          OR ls_packing-werks IS INITIAL.

            cs_execution-error = 'Inbound packaging snapshot is inconsistent; accounting was not attempted'.
            EXIT.
          ENDIF.

          IF ls_packing-lgort = gc_pack_storage.
            CONTINUE.
          ENDIF.

          CLEAR ls_storage.

          ls_storage-vbeln_vl = cs_execution-delivery.
          ls_storage-posnr_vl = ls_packing-posnr.
          ls_storage-kzlgo = abap_true.
          ls_storage-werks = ls_packing-werks.
          ls_storage-lgort = gc_pack_storage.
          ls_storage-xwmpp = abap_true.
          ls_storage-lgpla = ls_packing-lgpla.
          ls_storage-lgtyp = ls_packing-lgtyp.
          APPEND ls_storage TO lt_storage.
        ENDLOOP.
      ENDIF.

    ELSEIF cs_execution-operation = gc_op_baja OR cs_execution-operation = gc_op_baja_ficticia.

      cs_execution-step = gc_step_pack_picking.
      cs_execution-step_committed = abap_false.

      SELECT * FROM lips
        WHERE vbeln = @cs_execution-delivery
      AND posnr >= @gc_pack_position
        INTO TABLE @lt_packing.

      IF lt_packing IS NOT INITIAL.
        me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).

        IF cs_execution-fatal = abap_true.
          RETURN.
        ENDIF.
        lv_pack_picking = abap_true.

        LOOP AT lt_packing INTO DATA(ls_issue_packing).
          IF ls_issue_packing-vbeln <> cs_execution-delivery
            OR ls_issue_packing-posnr < gc_pack_position
          OR ls_issue_packing-lgmng < 0
          OR line_exists( cs_execution-mapping[ item-posnr = ls_issue_packing-posnr ] ).

            cs_execution-error = 'Packing picking snapshot overlaps content or has invalid delivery/quantity'.
            EXIT.
          ENDIF.

          CLEAR ls_storage.

          ls_storage-vbeln_vl = cs_execution-delivery.
          ls_storage-posnr_vl = ls_issue_packing-posnr.
          ls_storage-vbeln = cs_execution-delivery.
          ls_storage-posnn = ls_issue_packing-posnr.
          ls_storage-pikmg = ls_issue_packing-lgmng.
          APPEND ls_storage TO lt_storage.
        ENDLOOP.
      ENDIF.
    ENDIF.

    IF cs_execution-operation = gc_op_alta OR lt_packing IS NOT INITIAL.

      IF cs_execution-error IS INITIAL AND lt_storage IS NOT INITIAL.

        CLEAR: ls_vbkok, lv_error, lv_error_item, lv_error_pod, lv_error_interface,
        lv_error_goods, lv_error_check, lv_error_partner, lv_error_serial, lv_subrc.

        ls_vbkok-vbeln_vl = cs_execution-delivery.

        CALL FUNCTION 'WS_DELIVERY_UPDATE_2'
          EXPORTING
            vbkok_wa                  = ls_vbkok
            delivery                  = cs_execution-delivery
            synchron                  = abap_true
            commit                    = abap_false
            update_picking            = lv_pack_picking
            if_error_messages_send    = abap_false
          IMPORTING
            ef_error_any              = lv_error
            ef_error_in_item_deletion = lv_error_item
            ef_error_in_pod_update    = lv_error_pod
            ef_error_in_interface     = lv_error_interface
            ef_error_in_goods_issue   = lv_error_goods
            ef_error_in_final_check   = lv_error_check
            ef_error_partner_update   = lv_error_partner
            ef_error_sernr_update     = lv_error_serial
          TABLES
            prot                      = lt_storage_prot
            vbpok_tab                 = lt_storage
          EXCEPTIONS
            error_message             = 1
            OTHERS                    = 2.

        lv_subrc = sy-subrc.

        IF lv_subrc <> 0.

          CLEAR ls_api_message.
          ls_api_message-id = sy-msgid.
          ls_api_message-type = sy-msgty.
          ls_api_message-number = sy-msgno.
          ls_api_message-message_v1 = sy-msgv1.
          ls_api_message-message_v2 = sy-msgv2.
          ls_api_message-message_v3 = sy-msgv3.
          ls_api_message-message_v4 = sy-msgv4.

          IF ls_api_message-id IS NOT INITIAL.
            MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
            WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO ls_api_message-message.

          ELSE.
            ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
          ENDIF.
          APPEND ls_api_message TO cs_execution-messages.
        ENDIF.

        LOOP AT lt_storage_prot INTO ls_protocol.
          CLEAR ls_api_message.

          ls_api_message-id = ls_protocol-msgid.
          ls_api_message-type = ls_protocol-msgty.
          ls_api_message-number = ls_protocol-msgno.
          ls_api_message-message_v1 = ls_protocol-msgv1.
          ls_api_message-message_v2 = ls_protocol-msgv2.
          ls_api_message-message_v3 = ls_protocol-msgv3.
          ls_api_message-message_v4 = ls_protocol-msgv4.

          IF ls_api_message-id IS NOT INITIAL.
            MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
            WITH ls_protocol-msgv1 ls_protocol-msgv2 ls_protocol-msgv3 ls_protocol-msgv4
            INTO ls_api_message-message.
          ENDIF.

          APPEND ls_api_message TO cs_execution-messages.
        ENDLOOP.

        IF lv_subrc <> 0 OR lv_error = abap_true OR lv_error_item = abap_true OR lv_error_pod = abap_true
        OR lv_error_interface = abap_true OR lv_error_goods = abap_true OR lv_error_check = abap_true
        OR lv_error_partner = abap_true OR lv_error_serial = abap_true
        OR line_exists( lt_storage_prot[ msgty = 'E' ] ) OR line_exists( lt_storage_prot[ msgty = 'A' ] )
        OR line_exists( lt_storage_prot[ msgty = 'X' ] ).

          ROLLBACK WORK.
          cs_execution-error = |Packing-item UPDATE failed IN { cs_execution-step }; accounting was NOT attempted|.
        ELSE.

          COMMIT WORK AND WAIT.
          lv_commit = sy-subrc.

          IF lv_commit <> 0.
            cs_execution-error = 'Packing-item commit is uncertain; do not repeat the delivery'.
          ENDIF.
        ENDIF.
      ENDIF.

      IF cs_execution-error IS NOT INITIAL.
        cs_execution-status = gc_uncertain.
      ELSE.
        cs_execution-step_committed = abap_true.
      ENDIF.

      me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
      IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
        RETURN.
      ENDIF.
    ENDIF.

    IF cs_execution-operation = gc_op_baja OR cs_execution-operation = gc_op_baja_ficticia.

      LOOP AT cs_execution-mapping INTO DATA(ls_ready_mapping).

        IF ls_ready_mapping-item-posnr IS INITIAL OR ls_ready_mapping-item-posnr >= gc_pack_position.
          cs_execution-error = 'Invalid content position in outbound readiness mapping; POST was not attempted'.
          EXIT.
        ENDIF.

        INSERT ls_ready_mapping-item-posnr INTO TABLE lt_ready_positions.
      ENDLOOP.

      IF lt_ready_positions IS INITIAL AND cs_execution-error IS INITIAL.
        cs_execution-error = 'No mapped content positions for outbound readiness; POST was not attempted'.
      ENDIF.

      LOOP AT lt_packing INTO DATA(ls_ready_pack).
        INSERT ls_ready_pack-posnr INTO TABLE lt_ready_positions.
      ENDLOOP.

      IF cs_execution-error IS INITIAL.

        GET TIME STAMP FIELD lv_ready_start.

        DO.

          CLEAR: lv_ready_wbstk.
          REFRESH: lt_ready_items, lt_ready_pending.

          SELECT SINGLE wbstk FROM likp
            WHERE vbeln = @cs_execution-delivery INTO @lv_ready_wbstk.

          IF lv_ready_wbstk = 'C'.

            SELECT DISTINCT mblnr, mjahr FROM matdoc
            WHERE vbeln_im = @cs_execution-delivery AND bwart = '201' AND cancelled = @space
            INTO TABLE @lt_existing_201 UP TO 2 ROWS.


            IF lines( lt_existing_201 ) = 1.
              cs_execution-error = |Delivery already posted: existing 201 { lt_existing_201[ 1 ]-mblnr }/{ lt_existing_201[ 1 ]-mjahr }; POST was NOT attempted|.
            ELSE.
              cs_execution-error = 'Delivery already posted without unique active 201 evidence; POST was not attempted'.
            ENDIF.
          ELSEIF lv_ready_wbstk <> 'A'.
            cs_execution-error = |Delivery goods movement status { lv_ready_wbstk } IS NOT safely unposted; POST was NOT attempted|.
          ELSE.

            SELECT posnr, lvsta, kosta FROM lips WHERE vbeln = @cs_execution-delivery
            INTO TABLE @lt_ready_items.

            LOOP AT lt_ready_positions INTO DATA(lv_ready_position).
              READ TABLE lt_ready_items INTO DATA(ls_ready_item) WITH TABLE KEY posnr = lv_ready_position.
              IF sy-subrc <> 0.
                cs_execution-error = |Missing POSITION { lv_ready_position } IN outbound readiness; POST was NOT attempted|.
                EXIT.
              ENDIF.

              IF ( lv_ready_position < gc_pack_position AND ls_ready_item-lvsta <> 'A'
              AND ls_ready_item-lvsta <> 'B' AND ls_ready_item-lvsta <> 'C' )
              OR ( ls_ready_item-kosta IS NOT INITIAL AND ls_ready_item-kosta <> 'A'
              AND ls_ready_item-kosta <> 'B' AND ls_ready_item-kosta <> 'C' ).
                cs_execution-error = |Unexpected WM OR picking status AT POSITION { lv_ready_position }; POST was NOT attempted|.
                EXIT.
              ENDIF.
              IF ( lv_ready_position < gc_pack_position AND ls_ready_item-lvsta <> 'C' )
              OR ls_ready_item-kosta = 'A' OR ls_ready_item-kosta = 'B'.
                APPEND ls_ready_item TO lt_ready_pending.
              ENDIF.
            ENDLOOP.
          ENDIF.

          GET TIME STAMP FIELD lv_ready_now.

          lv_ready_elapsed = cl_abap_tstmp=>subtract( tstmp1 = lv_ready_now tstmp2 = lv_ready_start ).
          IF lv_ready_wait_at IS NOT INITIAL.
            lv_ready_waited = cl_abap_tstmp=>subtract( tstmp1 = lv_ready_now tstmp2 = lv_ready_wait_at ).
            IF lv_ready_waited < lc_ready_interval.
              lv_ready_waited = lc_ready_interval.
            ENDIF.
            lv_run_waited = lv_run_waited + lv_ready_waited.

            EXPORT run_id = gv_execution_run waited = lv_run_waited TO MEMORY ID lc_ready_memory.

          ENDIF.

          IF cs_execution-error IS NOT INITIAL OR lt_ready_pending IS INITIAL.
            EXIT.
          ENDIF.

          IF lv_run_budget_read = abap_false.
            " The budget is session-local and valid only for this execution ID.

            IMPORT run_id = lv_ready_saved_run waited = lv_run_waited FROM MEMORY ID lc_ready_memory.
            IF sy-subrc <> 0 OR lv_ready_saved_run <> gv_execution_run. CLEAR lv_run_waited. ENDIF.

            lv_run_budget_read = abap_true.
          ENDIF.
          IF lv_ready_elapsed + lc_ready_interval > lc_ready_limit
          OR lv_run_waited + lc_ready_interval > lc_run_wait_limit.
            cs_execution-error = |Outbound readiness limit reached after { lv_ready_elapsed }s; POST was NOT attempted|.
            EXIT.
          ENDIF.
          lv_ready_wait_at = lv_ready_now.
          " All previous changes are committed and no SQL cursor remains open.

          WAIT UP TO lc_ready_interval SECONDS.

        ENDDO.
      ENDIF.

      IF cs_execution-error IS NOT INITIAL.
        CLEAR cs_execution-messages.
        LOOP AT lt_ready_pending INTO ls_ready_item.
          APPEND VALUE #(
          type = 'W'
          message = |POSITION { ls_ready_item-posnr }: WM={ ls_ready_item-lvsta } picking={ ls_ready_item-kosta }; POST NOT attempted| )
          TO cs_execution-messages.
        ENDLOOP.
        cs_execution-step = lc_ready_step.
        cs_execution-step_committed = abap_false.
        cs_execution-status = gc_uncertain.
        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
        RETURN.
      ENDIF.
    ENDIF.

    " POST inicia una confirmación distinta de PACK_SLOC o PACK_PICK.
    cs_execution-step = gc_step_post.
    cs_execution-step_committed = abap_false.

    me->_registrar_resultado( EXPORTING iv_started = abap_true CHANGING cs_execution = cs_execution ).
    IF cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.
    IF cs_execution-operation = gc_op_alta.

      CALL FUNCTION 'HU_GET_HUS'
        EXPORTING
          if_lock_hus = abap_true
          it_venum    = it_venum
        IMPORTING
          et_header   = lt_hu_header
          et_items    = lt_hu_items
          et_messages = lt_hu_messages
        EXCEPTIONS
          OTHERS      = 1.

      lv_subrc = sy-subrc.

      IF lv_subrc <> 0.
        CLEAR ls_api_message.

        ls_api_message-id = sy-msgid.
        ls_api_message-type = sy-msgty.
        ls_api_message-number = sy-msgno.
        ls_api_message-message_v1 = sy-msgv1.
        ls_api_message-message_v2 = sy-msgv2.
        ls_api_message-message_v3 = sy-msgv3.
        ls_api_message-message_v4 = sy-msgv4.

        IF ls_api_message-id IS NOT INITIAL.
          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.

        ELSE.
          ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
        ENDIF.
        APPEND ls_api_message TO cs_execution-messages.
      ENDIF.

      IF lv_subrc <> 0 OR lines( lt_hu_header ) <> lines( it_venum )
      OR line_exists( lt_hu_header[ hu_locked = space ] )
      OR line_exists( lt_hu_messages[ msgty = 'E' ] ) OR line_exists( lt_hu_messages[ msgty = 'A' ] ) OR line_exists( lt_hu_messages[ msgty = 'X' ] ).

        ROLLBACK WORK.

        cs_execution-error = 'Receipt HUs could not be locked for posting'.
        cs_execution-status = gc_uncertain.
        me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
        RETURN.
      ENDIF.
    ENDIF.

    CLEAR: ls_vbkok, lt_prot, lv_error, lv_error_item, lv_error_pod, lv_error_interface,
    lv_error_goods, lv_error_check, lv_error_partner, lv_error_serial.

    ls_vbkok-vbeln = cs_execution-delivery.
    ls_vbkok-vbeln_vl = cs_execution-delivery.
    ls_vbkok-wabuc = abap_true.
    ls_vbkok-wadat_ist = sy-datum.
    ls_vbkok-spe_auto_gr = xsdbool( cs_execution-operation = gc_op_alta ).
    lv_post_update_picking = xsdbool( cs_execution-operation = gc_op_alta ).

    IF cs_execution-operation <> gc_op_alta.
      LOOP AT cs_execution-mapping ASSIGNING FIELD-SYMBOL(<ls_mapping>).
        CLEAR ls_picking.

        ls_picking-vbeln_vl = cs_execution-delivery.
        ls_picking-posnr_vl = <ls_mapping>-item-posnr.
        ls_picking-vbeln = cs_execution-delivery.
        ls_picking-posnn = <ls_mapping>-item-posnr.
        ls_picking-pikmg = <ls_mapping>-item-lgmng.
        APPEND ls_picking TO lt_picking.
      ENDLOOP.
    ENDIF.


    CALL FUNCTION 'WS_DELIVERY_UPDATE_2'
      EXPORTING
        vbkok_wa                  = ls_vbkok
        delivery                  = cs_execution-delivery
        synchron                  = abap_true
        commit                    = abap_false
        update_picking            = lv_post_update_picking
        if_error_messages_send    = abap_false
      IMPORTING
        ef_error_any              = lv_error
        ef_error_in_item_deletion = lv_error_item
        ef_error_in_pod_update    = lv_error_pod
        ef_error_in_interface     = lv_error_interface
        ef_error_in_goods_issue   = lv_error_goods
        ef_error_in_final_check   = lv_error_check
        ef_error_partner_update   = lv_error_partner
        ef_error_sernr_update     = lv_error_serial
      TABLES
        prot                      = lt_prot
      EXCEPTIONS
        error_message             = 1
        OTHERS                    = 2.

    lv_subrc = sy-subrc.

    IF lv_subrc <> 0.
      CLEAR ls_api_message.

      ls_api_message-id = sy-msgid.
      ls_api_message-type = sy-msgty.
      ls_api_message-number = sy-msgno.
      ls_api_message-message_v1 = sy-msgv1.
      ls_api_message-message_v2 = sy-msgv2.
      ls_api_message-message_v3 = sy-msgv3.
      ls_api_message-message_v4 = sy-msgv4.

      IF ls_api_message-id IS NOT INITIAL.
        MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
        WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
        INTO ls_api_message-message.

      ELSE.
        ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
      ENDIF.
      APPEND ls_api_message TO cs_execution-messages.
    ENDIF.

    LOOP AT lt_prot INTO ls_protocol.
      CLEAR ls_api_message.

      ls_api_message-id = ls_protocol-msgid.
      ls_api_message-type = ls_protocol-msgty.
      ls_api_message-number = ls_protocol-msgno.
      ls_api_message-message_v1 = ls_protocol-msgv1.
      ls_api_message-message_v2 = ls_protocol-msgv2.
      ls_api_message-message_v3 = ls_protocol-msgv3.
      ls_api_message-message_v4 = ls_protocol-msgv4.

      IF ls_api_message-id IS NOT INITIAL.
        IF ls_api_message-id IS NOT INITIAL.
          MESSAGE ID ls_api_message-id TYPE 'S' NUMBER ls_api_message-number
          WITH ls_api_message-message_v1 ls_api_message-message_v2 ls_api_message-message_v3 ls_api_message-message_v4
          INTO ls_api_message-message.

        ELSE.
          ls_api_message-message = |{ cs_execution-step } RETURN { lv_subrc }|.
        ENDIF.
      ENDIF.
      APPEND ls_api_message TO cs_execution-messages.
    ENDLOOP.

    IF lv_subrc <> 0 OR lv_error = abap_true OR lv_error_item = abap_true OR lv_error_pod = abap_true
    OR lv_error_interface = abap_true OR lv_error_goods = abap_true OR lv_error_check = abap_true
    OR lv_error_partner = abap_true OR lv_error_serial = abap_true OR line_exists( lt_prot[ msgty = 'E' ] )
    OR line_exists( lt_prot[ msgty = 'A' ] ) OR line_exists( lt_prot[ msgty = 'X' ] ).

      ROLLBACK WORK.

      cs_execution-error = 'Synchronous delivery posting failed; earlier documents remain confirmed'.
      cs_execution-status = gc_uncertain.
    ELSE.

      COMMIT WORK AND WAIT.
      lv_commit = sy-subrc.

      SELECT SINGLE @abap_true FROM likp
        WHERE vbeln = @cs_execution-delivery
        AND wbstk = 'C'
        INTO @lv_complete.

      IF lv_commit <> 0 OR lv_complete <> abap_true.

        cs_execution-status = gc_uncertain.
        cs_execution-error = 'Posting commit/status is not confirmed; do not repeat the delivery'.

      ELSE.
        cs_execution-step_committed = abap_true.
      ENDIF.
    ENDIF.

    me->_registrar_resultado( CHANGING cs_execution = cs_execution ).
    IF cs_execution-error IS NOT INITIAL OR cs_execution-fatal = abap_true.
      RETURN.
    ENDIF.
  ENDMETHOD.
  
  METHOD _ejecutar_flujo.
    "baja -> negativo -> alta

    " preparar primero y ejecutar después por fichero/fase, con existencias recién consultadas.
    DATA: lx_flow              TYPE REF TO cx_root,
          lt_files             TYPE HASHED TABLE OF /vwk/pl0toc_file WITH UNIQUE KEY file_id,
          lt_settings          TYPE STANDARD TABLE OF /vwk/pl0toc_cons WITH EMPTY KEY,
          lv_head_count        TYPE i,
          lv_item_count        TYPE i,
          lv_head_invalid      TYPE abap_bool,
          lv_item_invalid      TYPE abap_bool,
          lv_exists            TYPE abap_bool,
          lt_phases            TYPE STANDARD TABLE OF /vwk/pl0toc_work-phase WITH EMPTY KEY,
          lt_operations        TYPE STANDARD TABLE OF /vwk/pl0toc_work-work_type WITH EMPTY KEY,
          lt_file_work         TYPE tyt_source_work,
          lt_phase_work        TYPE tyt_source_work,
          lt_updates           TYPE tyt_source_work,
          ls_source            TYPE /vwk/pl0toc_work,
          ls_member            TYPE /vwk/pl0toc_work,
          ls_prior             TYPE /vwk/pl0toc_work,
          lt_origins           TYPE SORTED TABLE OF ty_origin WITH UNIQUE KEY origin_key,
          ls_origin            TYPE ty_origin,
          lt_prior             TYPE tyt_source_work,
          ls_group             TYPE ty_grouped_position,
          ls_execution         TYPE ty_execution,
          lt_outcomes          TYPE HASHED TABLE OF ty_outcome WITH UNIQUE KEY orden operation,
          ls_outcome           TYPE ty_outcome,
          lt_phase_orders      TYPE tyt_orders,
          lv_status            TYPE /vwk/pl0toc_work-work_status,
          lv_error             TYPE string,
          lv_now               TYPE timestampl,
          lv_file_start        TYPE timestampl,
          lv_phase_start       TYPE timestampl,
          lv_operation_start   TYPE timestampl,
          lv_time_end          TYPE timestampl,
          lv_seconds           TYPE p LENGTH 16 DECIMALS 7,
          lv_needs_config      TYPE abap_bool,
          lv_source_subrc      TYPE sy-subrc,
          lv_file_id           TYPE /vwk/pl0toc_file-file_id,
          lt_diagnostic_events TYPE STANDARD TABLE OF /vwk/pl0toc_even WITH EMPTY KEY,
          ls_diagnostic_event  TYPE /vwk/pl0toc_even,
*          lt_diagnostic_logs   TYPE STANDARD TABLE OF /vwk/pl0toc_log2 WITH EMPTY KEY,
*          ls_diagnostic_log    TYPE /vwk/pl0toc_log2,
          ls_planning_issue    TYPE ty_plan_issue,
          lv_failed_operation  TYPE /vwk/pl0toc_work-work_type,
          lv_line_subrc        TYPE sy-subrc,
          lv_file_pending      TYPE abap_bool,
          lv_payload_quantity  TYPE bapi2017_gm_item_create-entry_qnt,
          lt_participants      TYPE tyt_orders,
          lt_lin               TYPE STANDARD TABLE OF /vwk/pl0toc_desc WITH EMPTY KEY,
          ls_omission          TYPE ty_plan_issue,
          lt_posted_orders     TYPE tyt_orders,
          lt_desc_rows         TYPE SORTED TABLE OF /vwk/pl0toc_desc WITH UNIQUE KEY orden,
          lr_desc_orders       TYPE tyt_order_range.

    IF gt_source_work IS INITIAL.
      RETURN.
    ENDIF.

    TRY.
        gv_execution_run = cl_system_uuid=>create_uuid_x16_static( ).

        SELECT * FROM /vwk/pl0toc_file
          FOR ALL ENTRIES IN @gt_source_work
        WHERE file_id = @gt_source_work-file_id
          INTO TABLE @lt_files.

        lv_needs_config = xsdbool(
        line_exists( gt_source_work[ phase = gc_phase_cha ] )
        OR line_exists( gt_source_work[ phase = gc_phase_pin ] ) OR line_exists( gt_source_work[ phase = gc_phase_mon ] ) ).

        IF lv_needs_config = abap_true.
          " Cada texto es opcional; su configuración nunca bloquea la logística
          CLEAR: gv_header_text_id, gv_item_text_id.
          TRY.

              SELECT * FROM /vwk/pl0toc_cons
              WHERE ampliacion = @gc_ampliacion
              AND ( campo = @gc_text_head_field OR campo = @gc_text_item_field )
              INTO TABLE @lt_settings.

              LOOP AT lt_settings INTO DATA(ls_setting).

                IF ls_setting-campo = gc_text_head_field.
                  lv_head_count = lv_head_count + 1.
                  gv_header_text_id = ls_setting-valor.

                  IF strlen( ls_setting-valor ) > 4.
                    lv_head_invalid = abap_true.
                  ENDIF.

                ELSEIF ls_setting-campo = gc_text_item_field.
                  lv_item_count = lv_item_count + 1.
                  gv_item_text_id = ls_setting-valor.

                  IF strlen( ls_setting-valor ) > 4.
                    lv_item_invalid = abap_true.
                  ENDIF.
                ENDIF.
              ENDLOOP.

              IF lv_head_count <> 1 OR lv_head_invalid = abap_true.
                CLEAR gv_header_text_id.
              ENDIF.
              IF lv_item_count <> 1 OR lv_item_invalid = abap_true.
                CLEAR gv_item_text_id.
              ENDIF.

              IF gv_header_text_id IS NOT INITIAL.
                SELECT SINGLE @abap_true FROM ttxid
                  WHERE tdobject = @gc_text_head_object
                  AND tdid = @gv_header_text_id
                  INTO @lv_exists.
                IF sy-subrc <> 0.
                  CLEAR gv_header_text_id.
                ENDIF.
              ENDIF.

              IF gv_item_text_id IS NOT INITIAL.
                SELECT SINGLE @abap_true FROM ttxid
                  WHERE tdobject = @gc_text_item_object
                  AND tdid = @gv_item_text_id
                  INTO @lv_exists.
                IF sy-subrc <> 0.
                  CLEAR gv_item_text_id.
                ENDIF.
              ENDIF.

            CATCH cx_root INTO lx_flow.
              CLEAR: gv_header_text_id, gv_item_text_id.
              APPEND |OPTIONAL TEXT configuration unavailable: { lx_flow->get_text( ) }| TO gs_result-text_warnings.
          ENDTRY.

          IF gv_header_text_id IS INITIAL.
            APPEND 'Optional header text disabled: TEXT_ID_HEAD missing, ambiguous or invalid' TO gs_result-text_warnings.
          ENDIF.

          IF gv_item_text_id IS INITIAL.
            APPEND 'Optional item texts disabled: TEXT_ID_ITEM missing, ambiguous or invalid' TO gs_result-text_warnings.
          ENDIF.

          IF gv_master_attempted = abap_false.
            me->_preparar_fis( ).
          ENDIF.
        ENDIF.

        lt_phases = VALUE #( ( gc_phase_cha ) ( gc_phase_pin ) ( gc_phase_mon ) ).
        lt_operations = VALUE #( ( CONV #( gc_op_baja ) ) ( CONV #( gc_op_negativa ) ) ( CONV #( gc_op_alta ) ) ( CONV #( gc_op_baja_ficticia ) ) ).

        LOOP AT gt_source_work INTO ls_source GROUP BY ls_source-file_id INTO lv_file_id.
          GET TIME STAMP FIELD lv_file_start.

          READ TABLE lt_files INTO DATA(ls_file) WITH TABLE KEY file_id = lv_file_id.

          IF sy-subrc <> 0.

            LOOP AT gt_source_work INTO ls_member WHERE file_id = lv_file_id.
              APPEND VALUE #( work_id = ls_member-work_id message = 'File provenance is unavailable; no operation was attempted' ) TO gs_result-issues.
              APPEND ls_member-work_id TO gs_result-execution_failed_work_ids.
            ENDLOOP.

            APPEND lv_file_id TO gs_result-failed_file_ids.
            CONTINUE.
          ENDIF.

          REFRESH: lt_file_work, gt_failed_preparation, gt_ready_preparation.

          LOOP AT GROUP lv_file_id INTO ls_member.

            APPEND ls_member TO lt_file_work.

            IF ls_member-phase = gc_phase_fis AND NOT line_exists( gs_result-prepared_work_ids[ table_line = ls_member-work_id ] ).
              INSERT ls_member-orden INTO TABLE gt_failed_preparation.

            ELSEIF ls_member-phase = gc_phase_fis.
              INSERT ls_member-orden INTO TABLE gt_ready_preparation.
            ENDIF.
          ENDLOOP.
          " LIN registra la orden, no ejecuta logística: se preservan las filas DESC existentes
          REFRESH lt_lin.

          LOOP AT lt_file_work INTO ls_member WHERE phase = gc_phase_lin.
            APPEND VALUE /vwk/pl0toc_desc( orden = ls_member-orden ) TO lt_lin.
          ENDLOOP.

          IF lt_lin IS NOT INITIAL.

            INSERT /vwk/pl0toc_desc FROM TABLE @lt_lin ACCEPTING DUPLICATE KEYS.
            COMMIT WORK AND WAIT.
            lv_line_subrc = sy-subrc.

          ENDIF.

          LOOP AT lt_phases INTO DATA(lv_phase).
            REFRESH: lt_phase_work, lt_origins, lt_prior, gt_attempted_work, lt_phase_orders, lt_outcomes.

            LOOP AT lt_file_work INTO ls_member WHERE phase = lv_phase.
              APPEND ls_member TO lt_phase_work.
              INSERT ls_member-orden INTO TABLE lt_phase_orders.
            ENDLOOP.

            IF lt_phase_work IS INITIAL.
              CONTINUE.
            ENDIF.
            GET TIME STAMP FIELD lv_phase_start.

            LOOP AT lt_phase_orders INTO DATA(lv_order).
              ls_origin-origin_key = |OC:{ lv_order }:{ lv_phase }:{ gc_op_baja_legacy }|.
              INSERT ls_origin INTO TABLE lt_origins.

              LOOP AT lt_operations INTO DATA(lv_operation).
                ls_origin-origin_key = |OC:{ lv_order }:{ lv_phase }:{ lv_operation }|.
                INSERT ls_origin INTO TABLE lt_origins.
              ENDLOOP.
            ENDLOOP.

            SELECT * FROM /vwk/pl0toc_work
              FOR ALL ENTRIES IN @lt_origins
            WHERE origin_key = @lt_origins-origin_key
              INTO TABLE @lt_prior.

            INSERT LINES OF lt_prior INTO TABLE gt_attempted_work.

            DATA(ls_plan) = me->_planificar_fase( is_file = ls_file iv_phase = lv_phase it_source_work = lt_phase_work ).

            LOOP AT lt_operations INTO lv_operation.
              CLEAR ls_execution.
              ls_execution-file = ls_file.
              ls_execution-omissions = ls_plan-omissions.
              DELETE ls_execution-omissions WHERE warning_step = gc_step_route_skip.
              ls_execution-phase = lv_phase.
              ls_execution-operation = lv_operation.

              LOOP AT ls_plan-grouped_positions INTO ls_group WHERE posting-operation = lv_operation.
                APPEND ls_group TO ls_execution-items.
                IF ls_group-blocked = abap_true.
                  ls_execution-error = 'The grouped operation contains planning errors; no subset reconstruction is allowed'.
                ENDIF.
                CLEAR: ls_group.
              ENDLOOP.

              IF ls_execution-items IS INITIAL.
                CONTINUE.
              ENDIF.

              GET TIME STAMP FIELD lv_operation_start.

              LOOP AT ls_execution-items INTO ls_group.
                lv_payload_quantity = ls_group-posting-menge.
                IF lv_payload_quantity <> ls_group-posting-menge.
                  ls_execution-error = 'BAPI quantity precision would change the reserved quantity; no attempt was created'.
                  EXIT.
                ENDIF.
              ENDLOOP.

              IF ls_execution-error IS INITIAL.
                me->_reservar_operacion( CHANGING cs_execution = ls_execution ).

                IF ls_execution-status = gc_running AND ls_execution-error IS INITIAL.
                  me->_crear_movimiento( CHANGING cs_execution = ls_execution ).

                  IF ls_execution-status = gc_running AND ls_execution-fatal = abap_false.
                    me->_procesar_logistica( CHANGING cs_execution = ls_execution ).
                  ENDIF.

                  IF ls_execution-status = gc_running AND ls_execution-error IS INITIAL AND ls_execution-fatal = abap_false.
                    TRY.

                        me->_guardar_textos( CHANGING cs_execution = ls_execution ).

                      CATCH cx_root INTO lx_flow.

                        ROLLBACK WORK.
                        APPEND |OPTIONAL TEXT boundary failed: { lx_flow->get_text( ) }| TO gs_result-text_warnings.
                    ENDTRY.

                    ls_execution-step = gc_step_done.
                    ls_execution-status = gc_confirmed.
                    me->_registrar_resultado( CHANGING cs_execution = ls_execution ).
                  ENDIF.
                ENDIF.

              ELSE.
                ls_execution-status = gc_failed.
              ENDIF.

              GET TIME STAMP FIELD lv_time_end.
              lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_operation_start ).
              WRITE: / 'OC_EXEC OPERATION', lv_file_id, lv_phase, lv_operation, 'SECONDS', lv_seconds.
              REFRESH lt_participants.

              LOOP AT ls_execution-items INTO ls_group.
                LOOP AT ls_group-contributions INTO DATA(ls_participant).
                  INSERT ls_participant-orden INTO TABLE lt_participants.
                ENDLOOP.
              ENDLOOP.

              IF ls_execution-claimed = abap_false AND ls_execution-error IS NOT INITIAL.
                CLEAR ls_execution-claims.

                LOOP AT lt_phase_work INTO ls_member.
                  IF line_exists( lt_participants[ table_line = ls_member-orden ] ).
                    APPEND ls_member TO ls_execution-claims.
                  ENDIF.
                ENDLOOP.

                ls_execution-step = 'PREFLIGHT'.
                me->_registrar_resultado( CHANGING cs_execution = ls_execution ).
              ENDIF.

              LOOP AT lt_participants INTO lv_order.
                INSERT VALUE #( orden = lv_order operation = lv_operation
                status = ls_execution-status message = ls_execution-error ) INTO TABLE lt_outcomes.
              ENDLOOP.
            ENDLOOP.

            REFRESH: lt_updates, lt_diagnostic_events." lt_diagnostic_logs.

            LOOP AT lt_phase_work INTO ls_member.
              lv_status = gc_confirmed.

              CLEAR: lv_error, lv_failed_operation.

              IF line_exists( ls_plan-issues[ orden = ls_member-orden operation = space ] )
              OR line_exists( ls_plan-issues[ orden = space operation = space ] ).
                lv_status = gc_failed.

                READ TABLE ls_plan-issues INTO ls_planning_issue WITH KEY orden = ls_member-orden operation = space.
                IF sy-subrc <> 0.
                  READ TABLE ls_plan-issues INTO ls_planning_issue WITH KEY orden = space operation = space.
                ENDIF.
                lv_error = ls_planning_issue-message.
              ENDIF.

              LOOP AT lt_operations INTO lv_operation.

                IF lv_operation = gc_op_alta AND lv_phase = gc_phase_mon.
                  CONTINUE.
                ENDIF.
                IF lv_operation = gc_op_baja_ficticia AND lv_phase = gc_phase_cha.
                  CONTINUE.
                ENDIF.

                READ TABLE lt_outcomes INTO ls_outcome WITH TABLE KEY orden = ls_member-orden operation = lv_operation.

                IF sy-subrc = 0 AND ls_outcome-status = gc_uncertain.
                  lv_status = gc_uncertain.
                  lv_error = ls_outcome-message.
                  lv_failed_operation = lv_operation.
                ENDIF.

                ls_origin-origin_key = |OC:{ ls_member-orden }:{ lv_phase }:{ lv_operation }|.

                READ TABLE gt_attempted_work INTO ls_prior WITH TABLE KEY origin_key = ls_origin-origin_key.
                IF sy-subrc <> 0 AND ( lv_operation = gc_op_baja OR lv_operation = gc_op_baja_ficticia ).

                  ls_origin-origin_key = |OC:{ ls_member-orden }:{ lv_phase }:{ gc_op_baja_legacy }|.

                  READ TABLE gt_attempted_work INTO ls_prior WITH TABLE KEY origin_key = ls_origin-origin_key.

                ENDIF.

                IF sy-subrc = 0.
                  ls_member-last_attempt_id = ls_prior-last_attempt_id.

                  IF ls_prior-work_status <> gc_confirmed.
                    lv_status = COND #( WHEN lv_status = gc_uncertain OR ls_prior-work_status = gc_uncertain OR ls_prior-work_status = gc_running THEN gc_uncertain ELSE gc_failed ).
                    lv_error = 'Business operation was already attempted but is not confirmed; automatic replay is forbidden'.
                    lv_failed_operation = lv_operation.
                  ENDIF.

                ELSE.
                  READ TABLE lt_outcomes INTO ls_outcome WITH TABLE KEY orden = ls_member-orden operation = lv_operation.
                  IF sy-subrc = 0 AND ls_outcome-status <> gc_confirmed.

                    lv_status = COND #( WHEN lv_status = gc_uncertain OR ls_outcome-status = gc_uncertain THEN gc_uncertain ELSE gc_failed ).
                    lv_error = ls_outcome-message.

                  ELSEIF line_exists( ls_plan-issues[ orden = ls_member-orden operation = lv_operation ] ).

                    IF lv_status <> gc_uncertain. lv_status = gc_failed. ENDIF.
                    READ TABLE ls_plan-issues INTO ls_planning_issue WITH KEY orden = ls_member-orden operation = lv_operation.
                    lv_error = ls_planning_issue-message.
                    lv_failed_operation = lv_operation.
                  ENDIF.
                ENDIF.
              ENDLOOP.

              GET TIME STAMP FIELD lv_now.

              ls_member-work_status = lv_status.
              ls_member-updated_at = lv_now.

              IF lv_status = gc_confirmed.
                ls_member-last_ok_step = 'PHASE_DONE'.
                ls_member-confirmed_at = lv_now.
                CLEAR ls_member-failed_step.

                IF line_exists( lt_posted_orders[ table_line = ls_member-orden ] )
                AND NOT line_exists( ls_plan-issues[ orden = ls_member-orden ] )
                AND NOT line_exists( ls_plan-issues[ orden = space ] ).
                  INSERT VALUE #( orden = ls_member-orden ) INTO TABLE lt_desc_rows.
                ENDIF.

              ELSE.
                ls_member-failed_step = 'PHASE_DONE'.
              ENDIF.

              APPEND ls_member TO lt_updates.

              IF lv_status <> gc_confirmed.
                CLEAR: ls_diagnostic_event. "ls_diagnostic_log.
                ls_diagnostic_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
                ls_diagnostic_event-run_id = gv_execution_run.
                ls_diagnostic_event-file_id = ls_member-file_id.
                ls_diagnostic_event-work_id = ls_member-work_id.
                ls_diagnostic_event-step = 'PHASE_DONE'.
                ls_diagnostic_event-resultado = COND #( WHEN lv_status = gc_uncertain THEN 'U' ELSE 'E' ).
                ls_diagnostic_event-error_category = 'FUNC'.
                ls_diagnostic_event-created_at = lv_now.
                ls_diagnostic_event-user_name = sy-uname.
                ls_diagnostic_event-msgty = 'E'.
                ls_diagnostic_event-message_v1 = ls_member-orden.
                ls_diagnostic_event-message_v2 = lv_failed_operation.
                ls_diagnostic_event-mensaje = lv_error.

                APPEND ls_diagnostic_event TO lt_diagnostic_events.

*                ls_diagnostic_log-tipo = COND #( WHEN lv_failed_operation = gc_op_alta THEN 'A' WHEN lv_failed_operation = gc_op_negativa THEN 'N' ELSE 'D' ).
*                ls_diagnostic_log-fase = 'PHASE_DONE'.
*                ls_diagnostic_log-fecha = sy-datum.
*                ls_diagnostic_log-hora = sy-uzeit.
*                ls_diagnostic_log-orden = ls_member-orden.
*                ls_diagnostic_log-msgty = 'E'.
*                ls_diagnostic_log-mensaje = lv_error.
*                APPEND ls_diagnostic_log TO lt_diagnostic_logs.
                APPEND VALUE #( work_id = ls_member-work_id message = lv_error ) TO gs_result-issues.
              ENDIF.

              LOOP AT ls_plan-omissions INTO ls_omission WHERE orden = ls_member-orden.
                CLEAR ls_diagnostic_event.
                ls_diagnostic_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
                ls_diagnostic_event-run_id = gv_execution_run.
                ls_diagnostic_event-file_id = ls_member-file_id.
                ls_diagnostic_event-work_id = ls_member-work_id.
                ls_diagnostic_event-step = gc_step_mard_skip.
                IF ls_omission-warning_step IS NOT INITIAL.
                  ls_diagnostic_event-step = ls_omission-warning_step.
                ENDIF.
                ls_diagnostic_event-resultado = 'W'.
                ls_diagnostic_event-created_at = lv_now.
                ls_diagnostic_event-user_name = sy-uname.
                ls_diagnostic_event-msgty = 'W'.
                ls_diagnostic_event-message_v1 = ls_member-orden.
                ls_diagnostic_event-message_v2 = ls_omission-phase.
                ls_diagnostic_event-mensaje = ls_omission-message.
                APPEND ls_diagnostic_event TO lt_diagnostic_events.
              ENDLOOP.
              LOOP AT ls_plan-fictitious_omissions INTO ls_omission WHERE orden = ls_member-orden.
                CLEAR ls_diagnostic_event.
                ls_diagnostic_event-event_id = cl_system_uuid=>create_uuid_x16_static( ).
                ls_diagnostic_event-run_id = gv_execution_run.
                ls_diagnostic_event-file_id = ls_member-file_id.
                ls_diagnostic_event-work_id = ls_member-work_id.
                ls_diagnostic_event-step = gc_step_fict_skip.
                ls_diagnostic_event-resultado = 'W'.
                ls_diagnostic_event-created_at = lv_now.
                ls_diagnostic_event-msgty = 'W'.
                ls_diagnostic_event-message_v1 = ls_member-orden.
                ls_diagnostic_event-message_v2 = ls_omission-phase.
                ls_diagnostic_event-mensaje = ls_omission-message.
                APPEND ls_diagnostic_event TO lt_diagnostic_events.
              ENDLOOP.
            ENDLOOP.

            UPDATE /vwk/pl0toc_work FROM TABLE @lt_updates.
            lv_source_subrc = sy-subrc.

            IF lt_diagnostic_events IS NOT INITIAL.
              INSERT /vwk/pl0toc_even FROM TABLE @lt_diagnostic_events.

              IF sy-subrc <> 0.
                lv_source_subrc = 4.
              ENDIF.

*              MODIFY /vwk/pl0toc_log2 FROM TABLE @lt_diagnostic_logs.
*              IF sy-subrc <> 0.
*                lv_source_subrc = 4.
*              ENDIF.
            ENDIF.

            IF lv_source_subrc = 0 AND lt_desc_rows IS NOT INITIAL.
              INSERT /vwk/pl0toc_desc FROM TABLE @lt_desc_rows ACCEPTING DUPLICATE KEYS.
              IF sy-subrc = 0 OR sy-subrc = 4.
                lr_desc_orders = VALUE #( FOR ls_desc IN lt_desc_rows
                ( sign = 'I' option = 'EQ' low = ls_desc-orden ) ).
                CASE lv_phase.
                  WHEN gc_phase_cha.
                    UPDATE /vwk/pl0toc_desc SET chapa = @abap_true WHERE orden IN @lr_desc_orders.
                  WHEN gc_phase_pin.
                    UPDATE /vwk/pl0toc_desc SET pintura = @abap_true WHERE orden IN @lr_desc_orders.
                  WHEN gc_phase_mon.
                    UPDATE /vwk/pl0toc_desc SET montaje = @abap_true WHERE orden IN @lr_desc_orders.
                ENDCASE.
                IF sy-subrc <> 0 OR sy-dbcnt <> lines( lt_desc_rows ). lv_source_subrc = 4. ENDIF.
              ELSE.
                lv_source_subrc = 4.
              ENDIF.
            ENDIF.

            IF lv_source_subrc = 0.
              COMMIT WORK AND WAIT.
              lv_source_subrc = sy-subrc.

            ELSE.
              ROLLBACK WORK.
            ENDIF.

            GET TIME STAMP FIELD lv_time_end.
            lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_phase_start ).
            WRITE: / 'OC_EXEC PHASE', lv_file_id, lv_phase, 'SECONDS', lv_seconds.

            LOOP AT lt_updates INTO ls_member.

              IF ls_member-work_status = gc_confirmed AND lv_source_subrc = 0.
                APPEND ls_member-work_id TO gs_result-completed_work_ids.

              ELSE.
                APPEND ls_member-work_id TO gs_result-execution_failed_work_ids.

                IF lv_source_subrc <> 0.
                  APPEND VALUE #( work_id = ls_member-work_id message = 'Source phase checkpoint batch failed; preserve confirmed document evidence' ) TO gs_result-issues.
                ENDIF.
              ENDIF.

              DELETE gs_result-pending_work_ids WHERE table_line = ls_member-work_id.
            ENDLOOP.
          ENDLOOP.

          REFRESH lt_updates.

          LOOP AT lt_file_work INTO ls_member WHERE phase = gc_phase_fis OR phase = gc_phase_lin.

            IF ( ls_member-phase = gc_phase_fis AND NOT line_exists( gs_result-prepared_work_ids[ table_line = ls_member-work_id ] ) )
            OR ( ls_member-phase = gc_phase_lin AND lv_line_subrc <> 0 ).
              CONTINUE.
            ENDIF.

            ls_member-work_status = gc_confirmed.
            ls_member-last_ok_step = COND #( WHEN ls_member-phase = gc_phase_lin THEN 'LIN_REG' ELSE 'FIS_READY' ).

            GET TIME STAMP FIELD ls_member-confirmed_at.
            ls_member-updated_at = ls_member-confirmed_at.
            APPEND ls_member TO lt_updates.
          ENDLOOP.

          IF lt_updates IS NOT INITIAL.

            UPDATE /vwk/pl0toc_work FROM TABLE @lt_updates.
            lv_source_subrc = sy-subrc.

            IF lv_source_subrc = 0.
              COMMIT WORK AND WAIT.
              lv_source_subrc = sy-subrc.
            ELSE.
              ROLLBACK WORK.
            ENDIF.

            LOOP AT lt_updates INTO ls_member.

              IF lv_source_subrc = 0.
                APPEND ls_member-work_id TO gs_result-completed_work_ids.
                DELETE gs_result-pending_work_ids WHERE table_line = ls_member-work_id.

              ELSE.
                APPEND ls_member-work_id TO gs_result-execution_failed_work_ids.
                APPEND VALUE #( work_id = ls_member-work_id message = 'Nonlogistic source checkpoint batch failed' ) TO gs_result-issues.
              ENDIF.
            ENDLOOP.
          ENDIF.

          GET TIME STAMP FIELD lv_time_end.
          lv_seconds = cl_abap_tstmp=>subtract( tstmp1 = lv_time_end tstmp2 = lv_file_start ).
          WRITE: / 'OC_EXEC FILE', lv_file_id, 'SECONDS', lv_seconds.

          CLEAR lv_file_pending.

          SELECT SINGLE @abap_true FROM /vwk/pl0toc_work
          WHERE file_id = @lv_file_id
          AND work_role = @gc_source_role
          AND work_type = @gc_work_type
          AND work_status <> @gc_confirmed
          INTO @lv_file_pending.

          IF lv_file_pending = abap_false AND ls_file-read_status = 'C'
          AND ls_file-process_status <> 'P' AND ls_file-process_status <> 'B' AND ls_file-process_status <> 'E'
          AND NOT line_exists( gs_result-failed_file_ids[ table_line = lv_file_id ] ).

            APPEND lv_file_id TO gs_result-completed_file_ids.

          ELSE.
            IF NOT line_exists( gs_result-failed_file_ids[ table_line = lv_file_id ] ).
              APPEND lv_file_id TO gs_result-failed_file_ids.
            ENDIF.
          ENDIF.
        ENDLOOP.

        gs_result-execution_complete = xsdbool(
        gs_result-preparation_done = abap_true
        AND gs_result-execution_failed_work_ids IS INITIAL
        AND gs_result-pending_work_ids IS INITIAL
        AND gs_result-failed_file_ids IS INITIAL ).

        gs_result-finalization_pending = xsdbool( gs_result-completed_file_ids IS NOT INITIAL ).

      CATCH cx_root INTO lx_flow.

        ROLLBACK WORK.
        LOOP AT gt_source_work INTO ls_source.
          IF NOT line_exists( gs_result-completed_work_ids[ table_line = ls_source-work_id ] ).

            APPEND ls_source-work_id TO gs_result-execution_failed_work_ids.
            APPEND VALUE #( work_id = ls_source-work_id message = lx_flow->get_text( ) ) TO gs_result-issues.
          ENDIF.
        ENDLOOP.

        gs_result-execution_complete = abap_false.
        gs_result-finalization_pending = xsdbool( gs_result-completed_file_ids IS NOT INITIAL ).
    ENDTRY.

  ENDMETHOD.
  
  
  