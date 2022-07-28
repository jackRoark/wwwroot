
<!--- SKUs we want --->
<CFQUERY NAME="q_allSKUs" DATASOURCE="#application.bhs_inventory1#" cachedwithin="#CreateTimeSpan(1,0,0,0)#">
    SELECT vc_sku AS in_aceNumber
    FROM tb_detail3
    WHERE sm_level2 * si_om  - sm_eachCost * si_om > 14
    AND dc_weight < 40
    AND dc_length < 48
    AND dc_width < 48
    AND dc_height < 48
    AND si_om = 1

    AND vc_sku NOT IN ( 
                            SELECT stk_num
                            FROM tb_detail_newDeleted
                            WHERE merch_cls_code IN(
                                                    SELECT ch_classID
                                                    FROM tb_classesNotUsed
                                                    )
                            )
    -- displays
    AND vc_shortDesc NOT LIKE 'NS%' --yeah, but what about 1630342 NSP PLANK2MAN 28' 500 LB 
</CFQUERY>

<!--- SKUs we DON'T want --->
<CFQUERY NAME="q_allSKUs" DATASOURCE="#application.bhs_inventory1#">
        SELECT in_aceNumber
        FROM tb_canceledNew_admin
        WHERE ch_status  LIKE 'H%' --but it's also excluding old hazmat
</CFQUERY>
<CFSET list_weDontWantH = QuotedValueList(q_allSKUs.in_aceNumber)>


<CFQUERY NAME="q_getNextSKU" dbtype="query">
    SELECT in_aceNumber
    FROM q_allSKUs
    WHERE in_aceNumber NOT IN  (#PreserveSingleQuotes(list_weDontWantH)#)
    AND in_aceNumber NOT IN (#SESSION.list_skipTheseSKUs#)
    AND in_aceNumber NOT IN (#APPLICATION.otherPeoplesSKUs#)
</CFQUERY>