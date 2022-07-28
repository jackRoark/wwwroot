SELECT COUNT(DISTINCT vc_sku ) FROM tb_uom

SELECT vc_sku, COUNT(vc_sku) AS numOcc
FROM tb_uom 
GROUP BY vc_sku
HAVING COUNT(vc_sku) > 1
ORDER BY COUNT(vc_sku) DESC

SELECT *
FROM tb_uom tbu1
WHERE EXISTS(
    SELECT vc_sku, COUNT(vc_sku) AS numOcc
    FROM tb_uom tbu2
    WHERE tbu1.vc_sku =  tbu2.vc_sku
    AND   tbu1.vc_uom <> tbu2.vc_uom
    GROUP BY vc_sku
    HAVING COUNT(vc_sku) > 1
)
ORDER BY vc_sku --4070



SELECT *
FROM tb_uom 
WHERE vc_sku = '4024170'



SELECT *
FROM tb_uom tbu1
WHERE EXISTS(
    SELECT *--vc_sku, COUNT(vc_sku) AS numOcc
    FROM tb_uom tbu2
    WHERE tbu1.vc_sku =  tbu2.vc_sku
    AND   tbu1.vc_uom <> tbu2.vc_uom
    --GROUP BY vc_sku
    --HAVING COUNT(vc_sku) > 1
)
ORDER BY vc_sku --4070