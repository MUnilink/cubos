select
    concat(trim(SB1.B1_GRUPO), ' ', upper(trim(SBM.BM_DESC))) as GRUPO,
    concat(SBM.BM_YGRUPO, ' ', (select trim(upper(ZA5010.ZA5_DESC)) from ZA5010 where ZA5010.D_E_L_E_T_ = '' and ZA5010.ZA5_COD = SBM.BM_YGRUPO)) as 'Grupo Primario',
    concat(SBM.BM_YSUBGRU, ' ', (select trim(upper(ZA6010.ZA6_DESC)) from ZA6010 where ZA6010.D_E_L_E_T_ = '' and ZA6010.ZA6_GRUPO = SBM.BM_YGRUPO and ZA6010.ZA6_SUBGRU = SBM.BM_YSUBGRU)) as 'SubGrupo',
    trim(SB1.B1_COD) as PRODUTO,
    trim(SB1.B1_DESC) as DESCRICAO,
    trim(SB1.B1_COD) as contador,
    concat(trim(SB1.B1_COD), ' - ', trim(SB1.B1_DESC)) as PROD_NOME,
    cast(SB1.B1_UCOM as date) as 'Data da Ultima Compra',
    cast(SB1.B1_UREV as date) as 'Data da Ultima Revisao',
    cast(SB1.B1_DATREF as date) as 'Data Referencia do Custo',
    cast(SB1.B1_CONINI as date) as 'Data do Consumo Inicial',
    cast(SB1.B1_DATASUB as date) as 'Data da Substituicao',
    cast(SB1.B1_VIGENC as date) as 'Data Vigencia Inicial',
    trim(SB1.B1_UM) as UN,
    trim(SB1.B1_SEGUM) as UN_2,
    trim(SB1.B1_LOCPAD) as ARMAZEM_PAD,
    cast(SB1.B1_UPRC as numeric(15, 2)) as ULT_PRECO,
    cast(SB1.B1_CUSTD as numeric(15, 2)) as PRECO_STD,
    trim(SB1.B1_YDESCRI) as DESC_FROTA,
    trim(SB1.B1_YMARCA) as OP_MARCA,
    trim(SB1.B1_YPARTNU) as PARTNUMBER,

    SB2.B2_FILIAL as FILIAL,
    SB2.B2_LOCAL as ARMAZEM,
    cast(SB2.B2_USAI as date) as 'Data da Ultima saida',
    cast(SB2.B2_DULT as date) as 'Data do Último Envio',
    convert(datetime, concat(SB2.B2_DMOV, ' ', SB2.B2_HMOV), 113) as 'Data do ultimo movimento',
    cast(isnull(SB2.B2_QATU, 0) as numeric(15, 2)) as QTD,
    cast(isnull(SB2.B2_VATU1, 0) as numeric(15, 2)) as VALOR,
    cast(isnull(SB2.B2_CM1, 0) as numeric(15, 2)) as CM
from SB2010 SB2
    inner join SB1010 SB1
        on SB1.D_E_L_E_T_ = ''
        and SB1.B1_COD = SB2.B2_COD
        and (SB1.B1_GRUPO like '1%' or SB1.B1_GRUPO like '22%')
        
        inner join SBM010 SBM
            on SBM.D_E_L_E_T_ = ''
            and SBM.BM_GRUPO = SB1.B1_GRUPO
where
        SB2.D_E_L_E_T_ = ''
