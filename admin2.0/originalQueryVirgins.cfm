
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFQUERY NAME="q_" DATASOURCE="#application.bhs_inventory1#">
               
    SELECT TOP 1 in_aceNumber
            FROM  tb_canceledNew_admin
            <CFIF SESSION.personloggedin EQ "no one">
                WHERE in_aceNumber IN (
                    SELECT DISTINCT vc_sku
                    FROM tb_longDesc2
                    WHERE vc_bulletText LIKE '%msds%'
                    )
            <CFELSE>
                --virgins:
                -- WHERE in_qty IS NULL
                -- AND (ch_status = 'nw')

                --NW
                --WHERE dt_dateUpdated < #DateAdd("D",-33 ,Now())#
                -- AND (ch_status = 'nw')

                --vi 
                WHERE ch_status = 'vi'--1
            </CFIF>
            --common
            AND in_aceNumber NOT IN (
                                    SELECT stk_num
                                    FROM tb_detail_newDeleted
                                    WHERE merch_cls_code IN(
                                                            SELECT ch_classID
                                                            FROM tb_classesNotUsed
                                                            )
                                    )
            AND in_aceNumber NOT IN (#SESSION.list_skipTheseSKUs#)
            AND in_aceNumber NOT IN (#APPLICATION.otherPeoplesSKUs#)
            ORDER BY dt_dateUpdated ASC

</CFQUERY>           