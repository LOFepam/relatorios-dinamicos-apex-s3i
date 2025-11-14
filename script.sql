insert into fepam.FEP_RLD_TIPO_PESO(tipo_peso)
values('NUM_RECLAMACAO_PUB');
insert into fepam.FEP_RLD_TIPO_PESO(tipo_peso)
values('NUM_DEMANDAS_MP');
insert into fepam.FEP_RLD_TIPO_PESO(tipo_peso)
values('VAZAO_EFLU_LIQ_LIC');
/
INSERT INTO fepam.FEP_RLD_PESO_PADRAO(RLDTP_ID,PARAMETRO,PESO)
VALUES(8,'MIN',1);
INSERT INTO fepam.FEP_RLD_PESO_PADRAO(RLDTP_ID,PARAMETRO,PESO)
VALUES(9,'MIN',1);
INSERT INTO fepam.FEP_RLD_PESO_PADRAO(RLDTP_ID,PARAMETRO,PESO)
VALUES(10,'MIN',1);
/
create or replace package fepam.pck_rel_dinamico is

  /*-------------------------------------------------------
  -- O objetivo dessa package é centralizar consultas que
  -- estarão disponíveis em relatório dinâmicos no APEX.
  -- Esta Package é uma versão BETA
  -- Luis Ricardo (DNA) - 01/09/2023
  -------------------------------------------------------*/

  type lsemp is record
       (pess_id                                 fep_pessoas.pess_id%type
       ,razao_social                            fep_pessoas.razao_social%type
       ,empto                                   fep_atividades_antropicas.atan_id%type
       ,empto_descr                             fep_atividades_antropicas.descricao%type
       ,coord_lat_empto                         fep_atividades_antropicas.coord_geo_lat_grau%type
       ,coord_long_empto                        fep_atividades_antropicas.coord_geo_long_grau%type
       ,raat_id                                 fep_atividades_antropicas.raat_id%type
       ,descricao_ramo_aividade                 fep_atividades_antropicas.descricao%type
       ,municipio                               fep_municipios.nome%type
       ,uf                                      fep_municipios.unfe_id%type
       ,regional                                varchar2(25)
       ,sigla_setor                             fep_setores.sigla%type
       ,nome_setor                              fep_setores.nome%type
       ,potencial                               varchar2(25)
       ,proc_id                                 fep_processos.proc_id%type
       ,proc_area_risco                         fep_processos.area_risco%type
       ,proc_tido_id                            fep_documentos.tido_id%type
       ,processo                                varchar2(16)
       ,dm_gera_port46                          fep_processos.dm_gera_port46%type
       ,situacao_processo                       varchar2(25)
       ,data_entrada_processo                   fep_processos.data_entrada%type
       ,docu_id                                 fep_documentos.docu_id%type
       ,numero_documento                        varchar2(10)
       ,situacao_documento                      varchar2(25)
       ,tido_id                                 fep_documentos.tido_id%type
       ,tido_abreviatura                        fep_tipos_documentos.abreviatura%type
       ,data_inicio_vigencia                    fep_documentos.data_inicio_vigencia%type
       ,data_fim_vigencia                       fep_documentos.data_fim_vigencia%type
       ,medida_porte                            fep_atividades_antropicas.medida_porte%type
       ,porte                                   varchar2(5)
       ,data_ult_vistoria                       date
       ,docu_ult_vist                           fep_documentos.docu_id%type
       ,num_ult_vist                            varchar2(50)
       ,qtd_proc_ai                             number
       ,seto_id                                 number
       ,tipo_licenca_peso                       number
       ,anos_vistoria_peso                      number
       ,tipo_empreendimento_peso                number
       ,auto_infracao_peso                      number
       ,porte_peso                              number
       ,renovacao_automatica_peso               number
       ,situacao_documento_peso                 number
       ,num_reclamacao_pub_peso                 number
       ,num_demandas_mp_peso                    number
       ,vazao_eflu_liq_lic_peso                 number
       ,indice_prioridade                       number
       );

  type lsemps is table of lsemp;

  type lsamo is record
       (data_programada                         fep_solicitacoes_amostragens.data_programada%type
       ,data_chegada                            fep_solicitacoes_amostragens.data_chegada%type
       ,nro_amostra                             fep_solicitacoes_amostragens.soam_id%type
       ,ano_solicitacao                         fep_solicitacoes_amostragens.ano_solicitacao%type
       ,poam_id                                 fep_solicitacoes_amostragens.poam_id%type
       ,codigo                                  fep_pontos_amostragens.codigo%type
       ,tipo_matriz_mabiental                   varchar2(255)
       ,moqu_id                                 fep_solicitacoes_amostragens.moqu_id%type
       ,monitoramento                           fep_monitoramentos_qualidades.descricao%type
       );

  type lsamos is table of lsamo;

  type lsbol is record
       (numero_ai_sol                           fep_processos.numero_ai_sol%type
       ,processo                                varchar2(16)
       ,observacoes                             fep_cobrancas.observacoes%type
       ,nro_bloqueto                            fep_historicos_pagamentos.nro_bloqueto%type
       ,valor_parcela                           fep_historicos_pagamentos.valor_parcela%type
       ,valor                                   fep_historicos_cobrancas.valor%type
       ,data_vencimento                         fep_historicos_cobrancas.data_vencimento%type
       ,data_pagto                              fep_historicos_pagamentos.data_pagto%type
       ,Nome_boleto_sacado                      fep_cobrancas.sacado%type
       ,Nome_empdor_processo                    fep_pessoas.razao_social%type
       ,status                                  fep_historicos_pagamentos.status%type
       ,empto                                   fep_atividades_antropicas.atan_id%type
       ,empto_descr                             fep_atividades_antropicas.descricao%type
       ,cobr_id                                 fep_cobrancas.cobr_id%type
       ,nro_parcelas                            fep_cobrancas.nro_parcelas%type
       );

  type lsbols is table of lsbol;

  function lista_empto_vistoria return lsemps pipelined;
  function lista_amostra_bancada return lsamos pipelined;
  function lista_boletos_vencer return lsbols pipelined;

  -- procedures e função do relatorio lista_empto_vistoria
  -- Luis Ricardo Oliveira (DNA) GLPI 48455
  procedure ativa_peso_padrao(pRldtp_id in number, pSeto_id in number);
  procedure atualiza_peso(pRldp_id in number, pPeso in number);
  function retorna_peso(pParametro varchar2, pTipo varchar2, pSeto_id number) return number;
  function retorna_divisor(pSeto_id number) return number;
  -- fim  GLPI 48455
end pck_rel_dinamico;
/
create or replace package body fepam.pck_rel_dinamico is


  function lista_empto_vistoria return lsemps pipelined
    is
      tEmpreendimentos           pck_rel_dinamico.lsemp;
    begin

      for empto in (with vistoria as(
                    select distinct pess.pess_id      empdor,
                                    pess.razao_social,
                                    ata1.atan_id      empto,
                                    ata1.descricao    empto_descr,
                                    nvl(loaa.coord_geo_lat_grau, ata1.coord_geo_lat_grau)  coord_lat_empto,
                                    nvl(loaa.coord_geo_long_grau, ata1.coord_geo_long_grau) coord_long_empto,
                                    ata1.raat_id,
                                    ata1.descricao    descricao_ramo_aividade,
                                    muni.nome         municipio,
                                    muni.unfe_id      uf,
                                    initcap(substr(pck_cadastros.fc_descricao_dominio('DM_REGIAO_LOCALIZACAO', muni.regiao_localizacao, 0), 1, 25)) regional,
                                    seto.sigla        sigla_setor,
                                    seto.nome         nome_setor,
                                    initcap(substr(pck_cadastros.fc_descricao_dominio('DM_POTENCIAL', raat.potencial, 0), 1, 25)) Potencial,
                                    Proc.Proc_Id,
                                    Proc.area_risco,
                                    proc.tido_id proc_tido_id,
                                    substr(lpad(proc.numero, 6, 0) || '-' || lpad(proc.orig_id, 4, 0) || '/' || lpad(proc.ano, 2, 0) || '-' || (proc.dv), 1, 16) processo,
                                    nvl(proc.dm_gera_port46,'N') Portaria_46,
                                    initcap(substr(pck_cadastros.fc_descricao_dominio('DM_SITUACAO_PROC', proc.situacao, 0), 1, 25)) situacao_processo,
                                    proc.data_entrada data_entrada_proc,
                                    Docu.Docu_Id,
                                    substr(lpad(docu.numero, 5, 0) || '/' || lpad(docu.ano, 4, 0), 1, 10) numero_documento,
                                    initcap(substr(pck_cadastros.fc_descricao_dominio('DM_SITUACAO_DOCU', docu.situacao, 0), 1, 25)) situacao_documento,
                                    docu.tido_id,
                                    tido.abreviatura tido_abreviatura,
                                    docu.data_inicio_vigencia,
                                    docu.data_fim_vigencia,
                                    ata1.medida_porte,
                                    decode(busca_porte(ata1.raat_id, ata1.medida_porte, 'S'), 'I', 'MIN', 'P', 'PEQ', 'M', 'MED', 'G', 'GDE', 'E', 'EXCEP') porte,
                                    (select max(vist.data_vistoria)
                                       from fep_vistorias vist
                                      where vist.atan_id = ata1.atan_id) Data_ult_vistoria,
                                    (select Max(Docu_Ult.Docu_Id)
                                      from  fep_Documentos Docu_Ult
                                      where Docu_Ult.Proc_Id = Proc.Proc_Id
                                        and Docu_Ult.Tido_Id(+) in( 1121,1122)
                                        and Docu_Ult.Situacao(+) = 'E') Docu_Ult_Vist,
                                      ( select max(Docu_Ult.Numero||'/'|| Docu_Ult.Ano) Num_Ult_Vist
                                      from  fep_Documentos Docu_Ult
                                      where Docu_Ult.Proc_Id = Proc.Proc_Id
                                        and Docu_Ult.Tido_Id(+) in( 1121,1122)
                                        and Docu_Ult.Situacao(+) = 'E') Num_Ult_Vist,
                                        FC_QTD_PROC_AI( ata1.atan_id) QTD_PROC_AI,
                                    seto.seto_id
                      from fep_atividades_antropicas  ata1,
                           fep_pessoas                pess,
                           fep_municipios             muni,
                           fep_responsabilidades      resp,
                           fep_ramos_atividades       raat,
                           fep_processos              proc,
                           fep_documentos             docu,
                           fep_assuntos_processos     aspr,
                           fep_setores                seto,
                           fep_tipos_documentos       tido,
                           fep_loc_ativ_antropicas    loaa,
                           fep_sub_classes_documentos sucd
                     where ata1.pess_id = pess.pess_id
                       and ata1.muni_id = muni.muni_id
                       and ata1.atan_id = resp.atan_id
                       and ata1.raat_id = raat.raat_id
                       and resp.resp_id = proc.resp_id
                       and proc.proc_id = docu.proc_id
                       and proc.aspr_id = aspr.aspr_id
                       --and proc.seto_id = seto.seto_id
                       and docu.seto_id = seto.seto_id
                       and docu.tido_id = tido.tido_id
                       and ata1.atan_id = loaa.atan_id(+)
                      -- and proc.proc_id = 518170
                      -- and loaa.escolhida = 'S'
                      and loaa.data_fim is null
                       and TIDO.SUCD_ID = SUCD.SUCD_ID
                      and seto.seto_id IN (2604, 223, 236, 2360, 2361, 2362, 2363, 2364, 2365, 2366, 2367,151, 152, 153, 154, 156, 157, 158, 159 , 160)
                      and proc.situacao = 'D'     -- D = DOCUMENTO EMITIDO
                      and docu.situacao IN ('E', 'G') -- G = PRORROGADO   e    E = EM VIGOR
                       AND SUCD.CLDO_ID IN (1, 2, 3, 4, 5, 6, 300, 305)),        -- Licenciamento
                vistoria_peso as(
                                select v.*
                                        ,pck_rel_dinamico.retorna_peso(v.tido_abreviatura, 'TIPO_LICENCA', v.Seto_id) TIPO_LICENCA_PESO
                                        ,pck_rel_dinamico.retorna_peso(CASE WHEN v.Data_ult_vistoria IS NULL THEN 'n' ELSE TO_CHAR(TO_NUMBER(TO_CHAR(SYSDATE,'YYYY')) - TO_NUMBER(TO_CHAR(v.Data_ult_vistoria,'YYYY'))) END, 'ANOS_VISTORIA', v.Seto_id) ANOS_VISTORIA_PESO
                                        ,pck_rel_dinamico.retorna_peso(to_char(v.raat_id,'FM999999990000D00'), 'TIPO_EMPREENDIMENTO', v.Seto_id) TIPO_EMPREENDIMENTO_PESO
                                        ,pck_rel_dinamico.retorna_peso(v.qtd_proc_ai, 'AUTO_INFRACAO', v.Seto_id) AUTO_INFRACAO_PESO
                                        ,pck_rel_dinamico.retorna_peso(v.PORTE, 'PORTE', v.Seto_id) PORTE_PESO
                                        ,pck_rel_dinamico.retorna_peso(v.Portaria_46, 'RENOVACAO_AUTOMATICA', v.Seto_id) RENOVACAO_AUTOMATICA_PESO
                                        ,pck_rel_dinamico.retorna_peso(v.SITUACAO_DOCUMENTO, 'SITUACAO_DOCUMENTO', v.Seto_id) SITUACAO_DOCUMENTO_PESO
                                        ,pck_rel_dinamico.retorna_peso('MIN', 'NUM_RECLAMACAO_PUB', v.Seto_id) NUM_RECLAMACAO_PUB_PESO
                                        ,pck_rel_dinamico.retorna_peso('MIN', 'NUM_DEMANDAS_MP', v.Seto_id) NUM_DEMANDAS_MP_PESO
                                        ,pck_rel_dinamico.retorna_peso('MIN', 'VAZAO_EFLU_LIQ_LIC', v.Seto_id) VAZAO_EFLU_LIQ_LIC_PESO
                                  from vistoria v)
                  select vp.*
                            ,(vp.tipo_licenca_peso *
                              vp.anos_vistoria_peso *
                              vp.tipo_empreendimento_peso *
                              vp.auto_infracao_peso *
                              vp.porte_peso *
                              vp.renovacao_automatica_peso *
                              vp.situacao_documento_peso *
                              vp.num_reclamacao_pub_peso *
                              vp.num_demandas_mp_peso *
                              vp.vazao_eflu_liq_lic_peso)/pck_rel_dinamico.retorna_divisor(vp.seto_id) indice_prioridade
                    from vistoria_peso vp)
      loop
        tEmpreendimentos        := empto;
        pipe row(tEmpreendimentos);
      end loop;
  end lista_empto_vistoria;
  --

  function lista_amostra_bancada return lsamos pipelined
    is
           tAmostras             pck_rel_dinamico.lsamo;
    begin
      for amoban in (
                      select fsa.data_programada,
                             fsa.data_chegada,
                             fsa.soam_id nro_amostra,
                             fsa.ano_solicitacao,
                             decode(fsa.grrq_id,3,fsa.poam_id,null) poam_id,
                             decode(fsa.grrq_id,3,null,fpa.codigo) codigo,
                             pck_cadastros.fc_descricao_dominio('DM_TIPO_MATRIZ',fsa.matriz_amostra_id,0) tipo_matriz_mabiental,
                             fsa.moqu_id,
                             fmq.descricao monitoramento
                      from FEP_SOLICITACOES_AMOSTRAGENS fsa,
                           fep_pontos_amostragens fpa,
                           fep_monitoramentos_qualidades fmq
                      where fsa.poam_id = fpa.poam_id(+)
                        and fsa.moqu_id = fmq.moqu_id(+)
      )
      loop
        tAmostras                := amoban;
        pipe row(tAmostras);
      end loop;

    end lista_amostra_bancada;

  function lista_boletos_vencer return lsbols pipelined
    is
           tBoletos             pck_rel_dinamico.lsbol;
    begin
      for boletos in (
                        select proc.numero_ai_sol,
                               substr(lpad(proc.numero, 6, 0) || '-' || lpad(proc.orig_id, 4, 0) || '/' ||
                                      lpad(proc.ano, 2, 0) || '-' || (proc.dv),1,16) processo,
                               cobr.Observacoes,
                               hipa.nro_bloqueto,
                               hipa.valor_parcela,
                               hicb.valor,
                               trunc(hipa.data_vencimento) data_vencimento,
                               hipa.data_pagto,
                               cobr.sacado Nome_boleto_sacado,
                               pess.razao_social Nome_empdor_processo,
                               hipa.status,
                               ata1.atan_id      empto,
                               ata1.descricao    empto_descr,
                               cobr.cobr_id,
                               cobr.nro_parcelas
                          from fep_historicos_cobrancas   hicb,
                               fep_historicos_pagamentos  hipa,
                               fep_cobrancas              cobr,
                               fep_motivos_cobrancas      mocb,
                               fep_processos              proc,
                               fep_responsabilidades      resp,
                               fep_pessoas                pess,
                               fep_atividades_antropicas  ata1
                        where hicb.hicb_id = hipa.hicb_id
                           and hicb.mocb_id = mocb.mocb_id
                           and hicb.hicb_id = cobr.hicb_id
                           and hicb.proc_id = proc.proc_id
                           and proc.resp_id = resp.resp_id
                           --and resp.pess_id = pess.pess_id
                           and ata1.pess_id = pess.pess_id
                           and ata1.atan_id = resp.atan_id
                          -- and proc.tido_id = 700
                           and mocb.mocb_id in (5, 38, 49, 50, 51, 52)/*
                           and ((hipa.data_pagto >= '05/07/2023')
                            or  (hipa.data_pagto is null
                           and   hipa.data_vencimento >= '01/10/2023'
                           and   hipa.status in (3, 4)))*/  -- 3 - EMITIDO; 4 - DIVERGENTE;
                        --order by hipa.data_pagto, hipa.data_vencimento, proc.numero_ai_sol;

      )
      loop
        tBoletos                := boletos;
        pipe row(tBoletos);
      end loop;
    end lista_boletos_vencer;

    -- GLPI 48455
    procedure ativa_peso_padrao(pRldtp_id in number, pSeto_id in number)
        is
        begin
            for p in (select frpp.parametro, frpp.peso
                          from FEP_RLD_PESO_PADRAO frpp
                          where frpp.rldtp_id = pRldtp_id)
                loop
                      insert into FEP_RLD_PESOS(parametro, peso, seto_id, rldtp_id)
                            values(p.parametro, p.peso, pSeto_id, pRldtp_id);
                end loop;
        end;

    procedure atualiza_peso(pRldp_id in number, pPeso in number)
        is
        begin
                update FEP_RLD_PESOS
                   set peso = pPeso
                 where rldp_id = pRldp_id;
        end;

    function retorna_peso(pParametro varchar2, pTipo varchar2, pSeto_id number) return number
        is
            l_peso  number;
        begin

             select P.peso into l_peso
              from FEP_RLD_PESOS P, FEP_RLD_TIPO_PESO TP
             where p.rldtp_id = tp.rldtp_id
               and p.seto_id = pSeto_id
               and tp.tipo_peso = pTipo
               and upper(p.parametro) = upper(pParametro);

               return l_peso;
            exception
                when others then return 0;
        end;

    function retorna_divisor(pSeto_id number) return number
        is
            l_divisor   number;
        begin
            l_divisor   :=
                pck_rel_dinamico.retorna_peso('LI', 'TIPO_LICENCA', pSeto_id) *
                pck_rel_dinamico.retorna_peso('n', 'ANOS_VISTORIA', pSeto_id) *
                pck_rel_dinamico.retorna_peso('2021,00', 'TIPO_EMPREENDIMENTO', pSeto_id) *
                pck_rel_dinamico.retorna_peso('10', 'AUTO_INFRACAO', pSeto_id) *
                pck_rel_dinamico.retorna_peso('EXCEP', 'PORTE', pSeto_id) *
                pck_rel_dinamico.retorna_peso('S', 'RENOVACAO_AUTOMATICA', pSeto_id) *
                pck_rel_dinamico.retorna_peso('VENCIDO', 'SITUACAO_DOCUMENTO', pSeto_id);

            if l_divisor = 0 then
                return 1;
            end if;
            return l_divisor/100;
            exception when others then return 1;
        end;
  -- fim  GLPI 48455
end pck_rel_dinamico;
/

---- na  aplicação APEX:
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "V_LISTA_EMPTO_VISTORIA" ("DB", "PESS_ID", "RAZAO_SOCIAL", "EMPTO", "EMPTO_DESCR", "COORD_LAT_EMPTO", "COORD_LONG_EMPTO", "RAAT_ID", "DESCRICAO_RAMO_AIVIDADE", "MUNICIPIO", "UF", "REGIONAL", "SIGLA_SETOR", "NOME_SETOR", "POTENCIAL", "PROC_ID", "PROC_AREA_RISCO", "PROC_TIDO_ID", "PROCESSO", "DM_GERA_PORT46", "SITUACAO_PROCESSO", "DATA_ENTRADA_PROCESSO", "DOCU_ID", "NUMERO_DOCUMENTO", "SITUACAO_DOCUMENTO", "TIDO_ID", "TIDO_ABREVIATURA", "DATA_INICIO_VIGENCIA", "DATA_FIM_VIGENCIA", "MEDIDA_PORTE", "PORTE", "DATA_ULT_VISTORIA", "DOCU_ULT_VIST", "NUM_ULT_VIST", "QTD_PROC_AI", "SETO_ID", "TIPO_LICENCA_PESO", "ANOS_VISTORIA_PESO", "TIPO_EMPREENDIMENTO_PESO", "AUTO_INFRACAO_PESO", "PORTE_PESO", "RENOVACAO_AUTOMATICA_PESO", "SITUACAO_DOCUMENTO_PESO", "NUM_RECLAMACAO_PUB_PESO", "NUM_DEMANDAS_MP_PESO", "VAZAO_EFLU_LIQ_LIC_PESO", "INDICE_PRIORIDADE") AS 
  select 'H' db,ls."PESS_ID",ls."RAZAO_SOCIAL",ls."EMPTO",ls."EMPTO_DESCR",ls."COORD_LAT_EMPTO",ls."COORD_LONG_EMPTO",ls."RAAT_ID",ls."DESCRICAO_RAMO_AIVIDADE",ls."MUNICIPIO",ls."UF",ls."REGIONAL",ls."SIGLA_SETOR",ls."NOME_SETOR",ls."POTENCIAL",ls."PROC_ID",ls."PROC_AREA_RISCO",ls."PROC_TIDO_ID",ls."PROCESSO",ls."DM_GERA_PORT46",ls."SITUACAO_PROCESSO",ls."DATA_ENTRADA_PROCESSO",ls."DOCU_ID",ls."NUMERO_DOCUMENTO",ls."SITUACAO_DOCUMENTO",ls."TIDO_ID",ls."TIDO_ABREVIATURA",ls."DATA_INICIO_VIGENCIA",ls."DATA_FIM_VIGENCIA",ls."MEDIDA_PORTE",ls."PORTE",ls."DATA_ULT_VISTORIA",ls."DOCU_ULT_VIST",ls."NUM_ULT_VIST",ls."QTD_PROC_AI",ls."SETO_ID",ls."TIPO_LICENCA_PESO",ls."ANOS_VISTORIA_PESO",ls."TIPO_EMPREENDIMENTO_PESO",ls."AUTO_INFRACAO_PESO",ls."PORTE_PESO",ls."RENOVACAO_AUTOMATICA_PESO",ls."SITUACAO_DOCUMENTO_PESO",ls."NUM_RECLAMACAO_PUB_PESO",ls."NUM_DEMANDAS_MP_PESO",ls."VAZAO_EFLU_LIQ_LIC_PESO",ls."INDICE_PRIORIDADE" from v_lista_empto_vistoria@dbl_fhml ls
    union all
    select 'P' db,ls."PESS_ID",ls."RAZAO_SOCIAL",ls."EMPTO",ls."EMPTO_DESCR",ls."COORD_LAT_EMPTO",ls."COORD_LONG_EMPTO",ls."RAAT_ID",ls."DESCRICAO_RAMO_AIVIDADE",ls."MUNICIPIO",ls."UF",ls."REGIONAL",ls."SIGLA_SETOR",ls."NOME_SETOR",ls."POTENCIAL",ls."PROC_ID",ls."PROC_AREA_RISCO",ls."PROC_TIDO_ID",ls."PROCESSO",ls."DM_GERA_PORT46",ls."SITUACAO_PROCESSO",ls."DATA_ENTRADA_PROCESSO",ls."DOCU_ID",ls."NUMERO_DOCUMENTO",ls."SITUACAO_DOCUMENTO",ls."TIDO_ID",ls."TIDO_ABREVIATURA",ls."DATA_INICIO_VIGENCIA",ls."DATA_FIM_VIGENCIA",ls."MEDIDA_PORTE",ls."PORTE",ls."DATA_ULT_VISTORIA",ls."DOCU_ULT_VIST",ls."NUM_ULT_VIST",ls."QTD_PROC_AI",ls."SETO_ID",ls."TIPO_LICENCA_PESO",ls."ANOS_VISTORIA_PESO",ls."TIPO_EMPREENDIMENTO_PESO",ls."AUTO_INFRACAO_PESO",ls."PORTE_PESO",ls."RENOVACAO_AUTOMATICA_PESO",ls."SITUACAO_DOCUMENTO_PESO",ls."NUM_RECLAMACAO_PUB_PESO",ls."NUM_DEMANDAS_MP_PESO",ls."VAZAO_EFLU_LIQ_LIC_PESO",ls."INDICE_PRIORIDADE" from v_lista_empto_vistoria@dbl_fprd ls;
