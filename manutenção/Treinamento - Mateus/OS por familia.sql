SELECT
    trim(STJ.TJ_FILIAL) AS FILIAL,
    trim(STJ.TJ_CCUSTO) AS CENTRO_CUSTO,
    trim(STJ.TJ_YITMCT) AS ATIVIDADE,
    trim(ST9.T9_CODFAMI) AS FAMILIA,
    COUNT(distinct STJ.TJ_ORDEM) AS QTD_OS
from STJ010 STJ (nolock)
    left join ST9010 ST9 (nolock) 
    on ST9.D_E_L_E_T_ = ' '
    and ST9.T9_FILIAL = left(STJ.TJ_FILIAL, len(ST9.T9_FLILIAL))
    and ST9.T9_CODBEM = STJ.TJ_CODBEM
where 
    STJ.D_E_L_E_T_ = ' '
group by
    trim(STJ.TJ_FILIAL),
    trim(STJ.TJ_CCUSTO),
    trim(STJ.TJ_YITMCT),
    trim(ST9.T9_CODFAMI)