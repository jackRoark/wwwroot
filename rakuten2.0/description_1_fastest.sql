UPDATE
    tbrc
SET --SELECT
    tbrc.description_1 = Table_B.col1
    -- ,Table_A.col2 = Table_B.col2
FROM
    tb_rakConsoleAdd AS tbrc
INNER JOIN 
    tb_temp_pivot_bullets AS tbpb
ON
    tbrc.vc_sku = tbpb.vc_sku
WHERE
    tbrc.description_1 IS NULL