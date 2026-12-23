with
CBSF as
(
    select
        upper(trim(F2B010.F2B_REGRA)) as F2B_REGRA,
        upper(trim(F2B010.F2B_DESC)) as F2B_DESC,
        upper(trim(F2B010.F2B_TRIB)) as F2B_TRIB,
        F2D010.F2D_TABELA as TABELA_DOC,
        cast(F2D010.F2D_BASE as numeric(15, 2)) AS IVA_BASE,
        cast(F2D010.F2D_ALIQ/100.0 as numeric(15, 6)) AS IVA_ALIQ,
        cast(F2D010.F2D_VALOR as numeric(15, 2)) AS IVA_VALOR,
        concat(F2D010.F2D_FILIAL, F2D010.F2D_IDREL) as VINC_IVANF
    from F2D010
        left join F2B010
            on F2B010.F2B_ID = F2D010.F2D_IDCAD
            and F2B010.D_E_L_E_T_ = ' '
    where
            F2D010.D_E_L_E_T_ = ' '
        and F2D010.F2D_DTEXCL = ' '
        and F2B010.F2B_TRIB = 'CBSFED'
),
IBSE as
(
    select
        upper(trim(F2B010.F2B_REGRA)) as F2B_REGRA,
        upper(trim(F2B010.F2B_DESC)) as F2B_DESC,
        upper(trim(F2B010.F2B_TRIB)) as F2B_TRIB,
        F2D010.F2D_TABELA as TABELA_DOC,
        cast(F2D010.F2D_BASE as numeric(15, 2)) AS IVA_BASE,
        cast(F2D010.F2D_ALIQ/100.0 as numeric(15, 6)) AS IVA_ALIQ,
        cast(F2D010.F2D_VALOR as numeric(15, 2)) AS IVA_VALOR,
        concat(F2D010.F2D_FILIAL, F2D010.F2D_IDREL) as VINC_IVANF
    from F2D010
        left join F2B010
            on F2B010.F2B_ID = F2D010.F2D_IDCAD
            and F2B010.D_E_L_E_T_ = ' '
    where
            F2D010.D_E_L_E_T_ = ' '
        and F2D010.F2D_DTEXCL = ' '
        and F2B010.F2B_TRIB = 'IBSEST'
),
IBSM as
(
    select
        upper(trim(F2B010.F2B_REGRA)) as F2B_REGRA,
        upper(trim(F2B010.F2B_DESC)) as F2B_DESC,
        upper(trim(F2B010.F2B_TRIB)) as F2B_TRIB,
        F2D010.F2D_TABELA as TABELA_DOC,
        cast(F2D010.F2D_BASE as numeric(15, 2)) AS IVA_BASE,
        cast(F2D010.F2D_ALIQ/100.0 as numeric(15, 6)) AS IVA_ALIQ,
        cast(F2D010.F2D_VALOR as numeric(15, 2)) AS IVA_VALOR,
        concat(F2D010.F2D_FILIAL, F2D010.F2D_IDREL) as VINC_IVANF
    from F2D010
        left join F2B010
            on F2B010.F2B_ID = F2D010.F2D_IDCAD
            and F2B010.D_E_L_E_T_ = ' '
    where
            F2D010.D_E_L_E_T_ = ' '
        and F2D010.F2D_DTEXCL = ' '
        and F2B010.F2B_TRIB = 'IBSMUN'
)

    select
        'ENTRADA' as DOCUMENTO_DE,
        SD1.D1_FILIAL as FILIAL,
        SD1.D1_SERIE as SERIE,
        SD1.D1_DOC as DOCUMENTO,
        SD1.D1_PEDIDO as PEDIDO,
        SD1.D1_ITEM as DOC_ITEM,
        left(SD1.D1_EMISSAO, 6) as PERIODO_EMI,
        left(SD1.D1_DTDIGIT, 6) as PERIODO,
        cast(SD1.D1_EMISSAO as date) as DT_EMISSAO,
        cast(SD1.D1_DTDIGIT as date) as DT_DIGITAC,
        SF1.F1_ESPECIE as ESPECIE_NF,
        SD1.D1_TIPO as DOC_TIPO,
        SD1.D1_ORIGLAN as ORIGEM_LANC,
        SF1.F1_TPFRETE as TIPO_FRETE,
        trim(SD1.D1_COD) as PRODUTO,
        trim(SB1.B1_DESC) as DESC_PRODUTO,
        trim(SB1.B1_GRUPO) as GRUPO_PRODUTO,
        trim(SBM.BM_DESC) as DESC_GRUPOPROD,
        trim(SD1.D1_TES) as TES,
        trim(SF4.F4_TEXTO) as DESC_TES,
        trim(SD1.D1_CF) as CFOP,
        trim(CFOP.X5_DESCRI) as DESC_CFOP,
        trim(SA2.A2_TIPO) as TIPO_CLIFOR,
        trim(SF1.F1_FORNECE) as BK_CLIFOR,
        trim(SA2.A2_NOME) as CLIENTE_FORNECEDOR,
        trim(SA2.A2_EST) as UF_CLIFOR,

        cast(coalesce(SD1.D1_TOTAL, 0) as decimal(14, 2)) as VL_FATURAMENTO_TOTAL,
        cast(coalesce(SD1.D1_VALICM, 0) as decimal(14, 2)) as VL_ICMS_FATURAMENTO,
        cast(coalesce(SD1.D1_VALIPI, 0) as decimal(14, 2)) as VL_IPI_FATURAMENTO,
        cast(coalesce(SD1.D1_VALFRE, 0) as decimal(14, 2)) as VL_FRETE_NF,
        cast(coalesce(SD1.D1_DESPESA, 0) as decimal(14, 2)) as VL_DESPESA,
        cast(coalesce(SD1.D1_TOTAL, 0) as decimal(14, 2)) as VL_FATURAMENTO_MERCADORIA,
        cast(coalesce(SD1.D1_VALIMP6, 0) as decimal(14, 2)) as VL_PIS_FATURAMENTO,
        cast(coalesce(SD1.D1_VALIMP5, 0) as decimal(14, 2)) as VL_COFINS_FATURAMENTO,
        cast(coalesce(SD1.D1_QUANT, 0) as decimal(13, 3)) as QTD_FATURADA_ITEM,
        cast(coalesce(SD1.D1_VALISS, 0) as decimal(14, 2)) as VL_ISS_FATURAMENTO,
        cast(coalesce(SD1.D1_ICMSRET, 0) as decimal(14, 2)) as VL_ICMS_SUBST_FATURAMENTO,
        cast(coalesce(SD1.D1_DESC, 0) as decimal(12, 2)) as VL_DESCONTO_FATURAMENTO,
        cast(coalesce(SD1.D1_VALIRR, 0) as decimal(14, 2)) as VL_IRF_FATURAMENTO,
        cast(coalesce(SD1.D1_VALINS, 0) as decimal(14, 2)) as VL_INSS_FATURAMENTO,
        cast(coalesce(SD1.D1_PESO * SD1.D1_QUANT, 0) as decimal(12, 4)) as PESO_LIQUIDO,
        cast(coalesce(SD1.D1_PESO, 0) as decimal(12, 4)) as PESO_BRUTO,
        cast(coalesce(SD1.D1_VUNIT, 0) as decimal(16, 4)) as VL_UNITARIO,
        cast(coalesce(SD1.D1_SEGURO, 0) as decimal(14, 2)) as VL_SEGURO,
        
        CBSF.F2B_REGRA as CBS_REGRA,
        CBSF.F2B_DESC as CBS_DESC,
        CBSF.F2B_TRIB as CBS_TRIB,
        CBSF.IVA_BASE as CBS_BASE,
        CBSF.IVA_ALIQ as CBS_ALIQ,
        CBSF.IVA_VALOR as CBS_VALOR,
        IBSE.F2B_REGRA as IBSEST_REGRA,
        IBSE.F2B_DESC as IBSEST_DESC,
        IBSE.F2B_TRIB as IBSEST_TRIB,
        IBSE.IVA_BASE as IBSEST_BASE,
        IBSE.IVA_ALIQ as IBSEST_ALIQ,
        IBSE.IVA_VALOR as IBSEST_VALOR,
        IBSM.F2B_REGRA as IBSMUN_REGRA,
        IBSM.F2B_DESC as IBSMUN_DESC,
        IBSM.F2B_TRIB as IBSMUN_TRIB,
        IBSM.IVA_BASE as IBSMUN_BASE,
        IBSM.IVA_ALIQ as IBSMUN_ALIQ,
        IBSM.IVA_VALOR as IBSMUN_VALOR,
        
        1 as QTD
    from SD1010 SD1
        inner join CBSF
            on CBSF.TABELA_DOC = 'SD1'
            and CBSF.VINC_IVANF = SD1.D1_FILIAL + SD1.D1_IDTRIB
        inner join IBSE
            on IBSE.TABELA_DOC = 'SD1'
            and IBSE.VINC_IVANF = SD1.D1_FILIAL + SD1.D1_IDTRIB
        inner join IBSM
            on IBSM.TABELA_DOC = 'SD1'
            and IBSM.VINC_IVANF = SD1.D1_FILIAL + SD1.D1_IDTRIB

        left join SF1010 SF1
            on SF1.F1_FILIAL = SD1.D1_FILIAL
            and SF1.F1_FORNECE = SD1.D1_FORNECE
            and SF1.F1_LOJA = SD1.D1_LOJA
            and SF1.F1_DOC = SD1.D1_DOC
            and SF1.F1_SERIE = SD1.D1_SERIE
            and SF1.D_E_L_E_T_= ' '

            left join SA2010 SA2
                on SA2.D_E_L_E_T_= ''
                and SA2.A2_COD = SF1.F1_FORNECE
                and SA2.A2_LOJA = SF1.F1_LOJA

        left join SB1010 SB1
            on SB1.D_E_L_E_T_= ''
            and SB1.B1_COD = SD1.D1_COD
        left join SF4010 SF4
            on SF4.D_E_L_E_T_ = ''
            and SF4.F4_CODIGO = SD1.D1_TES
        left join SX5010 CFOP
            on CFOP.D_E_L_E_T_ = ''
            and CFOP.X5_TABELA = '13'
            and CFOP.X5_CHAVE = SD1.D1_CF
        left join SBM010 SBM
            on SBM.D_E_L_E_T_ = ''
            and SBM.BM_GRUPO = SB1.B1_GRUPO
    where
            SD1.D_E_L_E_T_ = ''
        and SD1.D1_TIPO not in ('B', 'D')
        and SD1.D1_SERIE not in ('003', '100')

union
    select
        'SAÍDA' as DOCUMENTO_DE,
        SF2.F2_FILIAL as FILIAL,
        SF2.F2_SERIE as SERIE,
        SF2.F2_DOC as DOCUMENTO,
        SD2.D2_PEDIDO as PEDIDO,
        SD2.D2_ITEM as DOC_ITEM,
        left(SF2.F2_EMISSAO, 6) as PERIODO_EMI,
        left(SF2.F2_EMISSAO, 6) as PERIODO,
        cast(SF2.F2_EMISSAO as date) as DT_EMISSAO,
        cast(SF2.F2_EMISSAO as date) as DT_DIGITAC,
        SF2.F2_ESPECIE as ESPECIE_NF,
        SD2.D2_TIPO as DOC_TIPO,
        SD2.D2_ORIGLAN as ORIGEM_LANC,
        SF2.F2_TPFRETE as TIPO_FRETE,
        trim(SD2.D2_COD) as PRODUTO,
        trim(SB1.B1_DESC) as DESC_PRODUTO,
        trim(SB1.B1_GRUPO) as GRUPO_PRODUTO,
        trim(SBM.BM_DESC) as DESC_GRUPOPROD,
        trim(SD2.D2_TES) as TES,
        trim(SF4.F4_TEXTO) as DESC_TES,
        trim(SD2.D2_CF) as CFOP,
        trim(CFOP.X5_DESCRI) as DESC_CFOP,
        trim(SA1.A1_TIPO) as TIPO_CLIFOR,
        trim(SF2.F2_CLIENTE) as BK_CLIFOR,
        trim(SA1.A1_NOME) as CLIENTE_FORNECEDOR,
        trim(SA1.A1_EST) as UF_CLIFOR,

        cast(coalesce(SD2.D2_VALBRUT, 0) as decimal(14, 2)) as VL_FATURAMENTO_TOTAL,
        cast(coalesce(SD2.D2_VALICM, 0) as decimal(14, 2)) as VL_ICMS_FATURAMENTO,
        cast(coalesce(SD2.D2_VALIPI, 0) as decimal(14, 2)) as VL_IPI_FATURAMENTO,
        cast(coalesce(SD2.D2_VALFRE, 0) as decimal(14, 2)) as VL_FRETE_NF,
        cast(coalesce(SD2.D2_DESPESA, 0) as decimal(14, 2)) as VL_DESPESA,
        cast(coalesce(SD2.D2_TOTAL, 0) as decimal(14, 2)) as VL_FATURAMENTO_MERCADORIA,
        cast(coalesce(SD2.D2_VALIMP6, 0) as decimal(14, 2)) as VL_PIS_FATURAMENTO,
        cast(coalesce(SD2.D2_VALIMP5, 0) as decimal(14, 2)) as VL_COFINS_FATURAMENTO,
        cast(coalesce(SD2.D2_QUANT, 0) as decimal(13, 3)) as QTD_FATURADA_ITEM,
        cast(coalesce(SD2.D2_VALISS, 0) as decimal(14, 2)) as VL_ISS_FATURAMENTO,
        cast(coalesce(SD2.D2_ICMSRET, 0) as decimal(14, 2)) as VL_ICMS_SUBST_FATURAMENTO,
        cast(coalesce(SD2.D2_DESCON, 0) as decimal(12, 2)) as VL_DESCONTO_FATURAMENTO,
        cast(coalesce(SD2.D2_VALIRRF, 0) as decimal(14, 2)) as VL_IRF_FATURAMENTO,
        cast(coalesce(SD2.D2_VALINS, 0) as decimal(14, 2)) as VL_INSS_FATURAMENTO,
        cast(coalesce(SD2.D2_PESO * SD2.D2_QUANT, 0) as decimal(12, 4)) as PESO_LIQUIDO,
        cast(coalesce(SB1.B1_PESBRU * SD2.D2_QUANT, 0) as decimal(12, 4)) as PESO_BRUTO,
        cast(coalesce(SD2.D2_PRUNIT, 0) as decimal(16, 4)) as VL_UNITARIO,
        cast(coalesce(SD2.D2_SEGURO, 0) as decimal(14, 2)) as VL_SEGURO,
        
        CBSF.F2B_REGRA as CBS_REGRA,
        CBSF.F2B_DESC as CBS_DESC,
        CBSF.F2B_TRIB as CBS_TRIB,
        CBSF.IVA_BASE as CBS_BASE,
        CBSF.IVA_ALIQ as CBS_ALIQ,
        CBSF.IVA_VALOR as CBS_VALOR,
        IBSE.F2B_REGRA as IBSEST_REGRA,
        IBSE.F2B_DESC as IBSEST_DESC,
        IBSE.F2B_TRIB as IBSEST_TRIB,
        IBSE.IVA_BASE as IBSEST_BASE,
        IBSE.IVA_ALIQ as IBSEST_ALIQ,
        IBSE.IVA_VALOR as IBSEST_VALOR,
        IBSM.F2B_REGRA as IBSMUN_REGRA,
        IBSM.F2B_DESC as IBSMUN_DESC,
        IBSM.F2B_TRIB as IBSMUN_TRIB,
        IBSM.IVA_BASE as IBSMUN_BASE,
        IBSM.IVA_ALIQ as IBSMUN_ALIQ,
        IBSM.IVA_VALOR as IBSMUN_VALOR,
        
        1 as QTD
    from SD2010 SD2
        inner join CBSF
            on CBSF.TABELA_DOC = 'SD2'
            and CBSF.VINC_IVANF = SD2.D2_FILIAL + SD2.D2_IDTRIB
        inner join IBSE
            on IBSE.TABELA_DOC = 'SD2'
            and IBSE.VINC_IVANF = SD2.D2_FILIAL + SD2.D2_IDTRIB
        inner join IBSM
            on IBSM.TABELA_DOC = 'SD2'
            and IBSM.VINC_IVANF = SD2.D2_FILIAL + SD2.D2_IDTRIB
        left join SF2010 SF2
            on SF2.F2_FILIAL = SD2.D2_FILIAL
            and SF2.F2_CLIENTE = SD2.D2_CLIENTE
            and SF2.F2_LOJA = SD2.D2_LOJA
            and SF2.F2_DOC = SD2.D2_DOC
            and SF2.F2_SERIE = SD2.D2_SERIE
            and SF2.D_E_L_E_T_= ' '

            left join SA1010 SA1
                on SA1.D_E_L_E_T_= ''
                and SA1.A1_COD = SF2.F2_CLIENTE
                and SA1.A1_LOJA = SF2.F2_LOJA
        
        left join SB1010 SB1
            on SB1.D_E_L_E_T_= ''
            and SB1.B1_COD = SD2.D2_COD
        left join SF4010 SF4
            on SF4.D_E_L_E_T_ = ''
            and SF4.F4_CODIGO = SD2.D2_TES
        left join SX5010 CFOP
            on CFOP.D_E_L_E_T_ = ''
            and CFOP.X5_TABELA = '13'
            and CFOP.X5_CHAVE = SD2.D2_CF
        left join SBM010 SBM
            on SBM.D_E_L_E_T_ = ''
            and SBM.BM_GRUPO = SB1.B1_GRUPO
    where
            SD2.D_E_L_E_T_ = ''
        and SD2.D2_TIPO not in ('B', 'D')
        and SD2.D2_SERIE not in ('003', '100')
