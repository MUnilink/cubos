    select
        isnull(
        (
            select max(SB9010.B9_QINI)
            from SB9010
            where
                    left(SB9010.B9_DATA, 6) = left(SD3.D3_EMISSAO, 6)
                and SB9010.B9_FILIAL = SD3.D3_FILIAL
                and SB9010.B9_LOCAL = SD3.D3_LOCAL
                and SB9010.B9_COD = SD3.D3_COD
                and SB9010.D_E_L_E_T_ = ''
        ), 0.0) as QTD_INI,
        
        SB1.B1_COD as contador,
        trim(SB1.B1_COD) as PRODUTO,
        trim(SB1.B1_DESC) as NOMEPRODUTO,
        concat(trim(SB1.B1_GRUPO), ' - ', (select upper(trim(SBM010.BM_DESC)) from SBM010 where SBM010.D_E_L_E_T_ = '' and SBM010.BM_GRUPO = SB1.B1_GRUPO)) as GRUPO,
        trim(SB1.B1_UM) as UN,
        left(SD3.D3_EMISSAO, 6) as PERIODO,
        cast(SD3.D3_EMISSAO as date) as EMISSAO,
        SD3.D3_FILIAL as FILIAL,
        SD3.D3_LOCAL as ARMAZEM,
        concat(SF5.F5_CODIGO, ' - ', trim(SF5.F5_TEXTO)) as TIPO_MOV,
        
        case
            when SD3.D3_CF like 'ER[0-1]' then SD3.D3_CF + ' - ' + 'Estorno de produção manual/automática'
            when SD3.D3_CF like 'PR[0-1]' then SD3.D3_CF + ' - ' + 'Produção manual/automática'
            when right(SD3.D3_CF, 1) = '0' then left(SD3.D3_CF, 2) + ' - ' + 'Operação Manual (custo médio no estoque)'
            when right(SD3.D3_CF, 1) = '1' then left(SD3.D3_CF, 2) + ' - ' + 'Operação Automática (custo médio no estoque)'
            when right(SD3.D3_CF, 1) = '2' then left(SD3.D3_CF, 2) + ' - ' + 'Operação Automática (apropriação interna)'
            when right(SD3.D3_CF, 1) = '3' then left(SD3.D3_CF, 2) + ' - ' + 'Operação Manual (Apropriação Interna)'
            when right(SD3.D3_CF, 1) = '4' then left(SD3.D3_CF, 2) + ' - ' + 'Transferência (custo médio no estoque por local físico)'
            when right(SD3.D3_CF, 1) = '5' then left(SD3.D3_CF, 2) + ' - ' + 'Requisição para OP na NF (usa o custo do documento fiscal)'
            when right(SD3.D3_CF, 1) = '6' then left(SD3.D3_CF, 2) + ' - ' + 'Requisição Valorizada'
            when right(SD3.D3_CF, 1) = '7' then left(SD3.D3_CF, 2) + ' - ' + 'Transferência Múltipla (desmontagem de produtos)'
            when right(SD3.D3_CF, 1) = '8' then left(SD3.D3_CF, 2) + ' - ' + 'OBSOLETO - Integração com NF de Produtos Importados (SIGAEIC até a versão Advanced Protheus 6.09)'
            when right(SD3.D3_CF, 1) = '9' then left(SD3.D3_CF, 2) + ' - ' + 'Movimento para OP sem agreg. custo'
            when right(SD3.D3_CF, 1) = 'A' then left(SD3.D3_CF, 2) + ' - ' + 'Movimento Interno REA / DEA Gerado pela rotina MATA338'
        else 'outros' end as CF,
        
        SD3.D3_DOC as DOC,
        null as CLIFOR_COD,
        null as CLIFOR_LOJA,
        null as CLIFOR_DESC,
        SD3.D3_NUMSEQ as SEQ,
        SD3.D3_ESTORNO as ESTORNO,
        trim(SD3.D3_CC) as CCUSTO,
        trim(SD3.D3_ITEMCTA) as ATIVIDADE,

        STJ.TJ_ORDEM as OS_MNT,
        trim(ST9.T9_CODBEM) as EQUIPAMENTO,
        
        SD3.D3_CUSTO1 as CUSTO,
        SD3.D3_QUANT as QTD,
        case when SD3.D3_CF like 'R%' then -1*SD3.D3_CUSTO1 else SD3.D3_CUSTO1 end as CUSTO_MOV,
        case when SD3.D3_CF like 'R%' then -1*SD3.D3_QUANT else SD3.D3_QUANT end as QTD_MOV,
        case when SD3.D3_CF like 'R%' then 'SAI EST' when SD3.D3_CF like 'D%' then 'ENT EST' else 'outros' end as MOVIMENTO        
    from SD3010 SD3
        inner join SB1010 SB1
            on SB1.D_E_L_E_T_ = ''
            and SB1.B1_COD = SD3.D3_COD
            and SB1.B1_GRUPO = '1130'
        	
            left join STJ010 STJ
                on STJ.D_E_L_E_T_ = ''
                and STJ.TJ_FILIAL = SD3.D3_FILIAL
                and STJ.TJ_ORDEM + 'OS' + '001' = SD3.D3_OP

                left join ST9010 ST9
                    on ST9.D_E_L_E_T_ = ''
                    and ST9.T9_CODBEM = STJ.TJ_CODBEM

        left join SF5010 SF5
            on SF5.F5_FILIAL = '      '
            and SF5.F5_CODIGO = SD3.D3_TM
            and SF5.D_E_L_E_T_ = ' '
    where
            SD3.D_E_L_E_T_ = ''
union
    select
        isnull(
        (
            select max(SB9010.B9_QINI)
            from SB9010
            where
                    left(SB9010.B9_DATA, 6) = left(SD1.D1_DTDIGIT, 6)
                and SB9010.B9_FILIAL = SD1.D1_FILIAL
                and SB9010.B9_LOCAL = SD1.D1_LOCAL
                and SB9010.B9_COD = SD1.D1_COD
                and SB9010.D_E_L_E_T_ = ''
        ), 0.0) as QTD_INI,
        
        SB1.B1_COD as contador,
        trim(SB1.B1_COD) as PRODUTO,
        trim(SB1.B1_DESC) as NOMEPRODUTO,
        concat(trim(SB1.B1_GRUPO), ' - ', (select upper(trim(SBM010.BM_DESC)) from SBM010 where SBM010.D_E_L_E_T_ = '' and SBM010.BM_GRUPO = SB1.B1_GRUPO)) as GRUPO,
        trim(SB1.B1_UM) as UN,
        left(SD1.D1_DTDIGIT, 6) as PERIODO,
        cast(SD1.D1_DTDIGIT as date) as EMISSAO,
        SD1.D1_FILIAL as FILIAL,
        SD1.D1_LOCAL as ARMAZEM,
        concat(SF4.F4_CODIGO, ' - ', trim(SF4.F4_TEXTO)) as TIPO_MOV,
        
        case
            when SD1.D1_CF like 'ER[0-1]' then SD1.D1_CF + ' - ' + 'Estorno de produção manual/automática'
            when SD1.D1_CF like 'PR[0-1]' then SD1.D1_CF + ' - ' + 'Produção manual/automática'
            when right(SD1.D1_CF, 1) = '0' then left(SD1.D1_CF, 2) + ' - ' + 'Operação Manual (custo médio no estoque)'
            when right(SD1.D1_CF, 1) = '1' then left(SD1.D1_CF, 2) + ' - ' + 'Operação Automática (custo médio no estoque)'
            when right(SD1.D1_CF, 1) = '2' then left(SD1.D1_CF, 2) + ' - ' + 'Operação Automática (apropriação interna)'
            when right(SD1.D1_CF, 1) = '3' then left(SD1.D1_CF, 2) + ' - ' + 'Operação Manual (Apropriação Interna)'
            when right(SD1.D1_CF, 1) = '4' then left(SD1.D1_CF, 2) + ' - ' + 'Transferência (custo médio no estoque por local físico)'
            when right(SD1.D1_CF, 1) = '5' then left(SD1.D1_CF, 2) + ' - ' + 'Requisição para OP na NF (usa o custo do documento fiscal)'
            when right(SD1.D1_CF, 1) = '6' then left(SD1.D1_CF, 2) + ' - ' + 'Requisição Valorizada'
            when right(SD1.D1_CF, 1) = '7' then left(SD1.D1_CF, 2) + ' - ' + 'Transferência Múltipla (desmontagem de produtos)'
            when right(SD1.D1_CF, 1) = '8' then left(SD1.D1_CF, 2) + ' - ' + 'OBSOLETO - Integração com NF de Produtos Importados (SIGAEIC até a versão Advanced Protheus 6.09)'
            when right(SD1.D1_CF, 1) = '9' then left(SD1.D1_CF, 2) + ' - ' + 'Movimento para OP sem agreg. custo'
            when right(SD1.D1_CF, 1) = 'A' then left(SD1.D1_CF, 2) + ' - ' + 'Movimento Interno REA / DEA Gerado pela rotina MATA338'
        else 'outros' end as CF,
        
        SD1.D1_DOC as DOC,
        trim(SA2.A2_COD) as CLIFOR_COD,
        trim(SA2.A2_LOJA) as CLIFOR_LOJA,
        trim(SA2.A2_NOME) as CLIFOR_DESC,
        null as SEQ,
        null as ESTORNO,
        trim(SD1.D1_CC) as CCUSTO,
        trim(SD1.D1_ITEMCTA) as ATIVIDADE,

        STJ.TJ_ORDEM as OS_MNT,
        trim(ST9.T9_CODBEM) as EQUIPAMENTO,
        
        SD1.D1_CUSTO as CUSTO,
        SD1.D1_QUANT as QTD,
        case when SF4.F4_ESTOQUE = 'N' then 0.0 else SD1.D1_CUSTO end as CUSTO_MOV,
        case when SF4.F4_ESTOQUE = 'N' then 0.0 else SD1.D1_QUANT end as QTD_MOV,
        'ENT NF' as MOVIMENTO        
    from SD1010 SD1
        inner join SB1010 SB1
            on SB1.D_E_L_E_T_ = ''
            and SB1.B1_COD = SD1.D1_COD
            and SB1.B1_GRUPO = '1130'
        	
            left join STJ010 STJ
                on STJ.D_E_L_E_T_ = ''
                and STJ.TJ_FILIAL = SD1.D1_FILIAL
                and STJ.TJ_ORDEM + 'OS' + '001' = SD1.D1_OP

                left join ST9010 ST9
                    on ST9.D_E_L_E_T_ = ''
                    and ST9.T9_CODBEM = STJ.TJ_CODBEM

        left join SF4010 SF4
            on SF4.F4_FILIAL = '      '
            and SF4.F4_CODIGO = SD1.D1_TES
            and SF4.D_E_L_E_T_ = ' '
        left join SA2010 SA2
            on SA2.D_E_L_E_T_= ''
            and SA2.A2_COD = SD1.D1_FORNECE
            and SA2.A2_LOJA = SD1.D1_LOJA
    where
            SD1.D_E_L_E_T_ = ''
union
    select
        isnull(
        (
            select max(SB9010.B9_QINI)
            from SB9010
            where
                    left(SB9010.B9_DATA, 6) = left(SD2.D2_EMISSAO, 6)
                and SB9010.B9_FILIAL = SD2.D2_FILIAL
                and SB9010.B9_LOCAL = SD2.D2_LOCAL
                and SB9010.B9_COD = SD2.D2_COD
                and SB9010.D_E_L_E_T_ = ''
        ), 0.0) as QTD_INI,
        
        SB1.B1_COD as contador,
        trim(SB1.B1_COD) as PRODUTO,
        trim(SB1.B1_DESC) as NOMEPRODUTO,
        concat(trim(SB1.B1_GRUPO), ' - ', (select upper(trim(SBM010.BM_DESC)) from SBM010 where SBM010.D_E_L_E_T_ = '' and SBM010.BM_GRUPO = SB1.B1_GRUPO)) as GRUPO,
        trim(SB1.B1_UM) as UN,
        left(SD2.D2_EMISSAO, 6) as PERIODO,
        cast(SD2.D2_EMISSAO as date) as EMISSAO,
        SD2.D2_FILIAL as FILIAL,
        SD2.D2_LOCAL as ARMAZEM,
        concat(SF4.F4_CODIGO, ' - ', trim(SF4.F4_TEXTO)) as TIPO_MOV,
        
        case
            when SD2.D2_CF like 'ER[0-1]' then SD2.D2_CF + ' - ' + 'Estorno de produção manual/automática'
            when SD2.D2_CF like 'PR[0-1]' then SD2.D2_CF + ' - ' + 'Produção manual/automática'
            when right(SD2.D2_CF, 1) = '0' then left(SD2.D2_CF, 2) + ' - ' + 'Operação Manual (custo médio no estoque)'
            when right(SD2.D2_CF, 1) = '1' then left(SD2.D2_CF, 2) + ' - ' + 'Operação Automática (custo médio no estoque)'
            when right(SD2.D2_CF, 1) = '2' then left(SD2.D2_CF, 2) + ' - ' + 'Operação Automática (apropriação interna)'
            when right(SD2.D2_CF, 1) = '3' then left(SD2.D2_CF, 2) + ' - ' + 'Operação Manual (Apropriação Interna)'
            when right(SD2.D2_CF, 1) = '4' then left(SD2.D2_CF, 2) + ' - ' + 'Transferência (custo médio no estoque por local físico)'
            when right(SD2.D2_CF, 1) = '5' then left(SD2.D2_CF, 2) + ' - ' + 'Requisição para OP na NF (usa o custo do documento fiscal)'
            when right(SD2.D2_CF, 1) = '6' then left(SD2.D2_CF, 2) + ' - ' + 'Requisição Valorizada'
            when right(SD2.D2_CF, 1) = '7' then left(SD2.D2_CF, 2) + ' - ' + 'Transferência Múltipla (desmontagem de produtos)'
            when right(SD2.D2_CF, 1) = '8' then left(SD2.D2_CF, 2) + ' - ' + 'OBSOLETO - Integração com NF de Produtos Importados (SIGAEIC até a versão Advanced Protheus 6.09)'
            when right(SD2.D2_CF, 1) = '9' then left(SD2.D2_CF, 2) + ' - ' + 'Movimento para OP sem agreg. custo'
            when right(SD2.D2_CF, 1) = 'A' then left(SD2.D2_CF, 2) + ' - ' + 'Movimento Interno REA / DEA Gerado pela rotina MATA338'
        else 'outros' end as CF,
        
        SD2.D2_DOC as DOC,
        trim(SA1.A1_COD) as CLIFOR_COD,
        trim(SA1.A1_LOJA) as CLIFOR_LOJA,
        trim(SA1.A1_NOME) as CLIFOR_DESC,
        null as SEQ,
        null as ESTORNO,
        trim(SD2.D2_CCUSTO) as CCUSTO,
        trim(SD2.D2_ITEMCC) as ATIVIDADE,

        STJ.TJ_ORDEM as OS_MNT,
        trim(ST9.T9_CODBEM) as EQUIPAMENTO,
        
        SD2.D2_CUSTO1 as CUSTO,
        SD2.D2_QUANT as QTD,
        case when SF4.F4_ESTOQUE = 'N' then 0.0 else -1*SD2.D2_CUSTO1 end as CUSTO_MOV,
        case when SF4.F4_ESTOQUE = 'N' then 0.0 else -1*SD2.D2_QUANT end as QTD_MOV,
        'SAI NF' as MOVIMENTO
        
    from SD2010 SD2
        inner join SB1010 SB1
            on SB1.D_E_L_E_T_ = ''
            and SB1.B1_COD = SD2.D2_COD
            and SB1.B1_GRUPO = '1130'
        	
            left join STJ010 STJ
                on STJ.D_E_L_E_T_ = ''
                and STJ.TJ_FILIAL = SD2.D2_FILIAL
                and STJ.TJ_ORDEM + 'OS' + '001' = SD2.D2_OP

                left join ST9010 ST9
                    on ST9.D_E_L_E_T_ = ''
                    and ST9.T9_CODBEM = STJ.TJ_CODBEM

        left join SF4010 SF4
            on SF4.F4_FILIAL = '      '
            and SF4.F4_CODIGO = SD2.D2_TES
            and SF4.D_E_L_E_T_ = ' '
        left join SA1010 SA1
            on SA1.D_E_L_E_T_= ''
            and SA1.A1_COD = SD2.D2_CLIENTE
            and SA1.A1_LOJA = SD2.D2_LOJA
    where
            SD2.D_E_L_E_T_ = ''
