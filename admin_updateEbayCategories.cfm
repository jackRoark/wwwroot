<!--- ==========================================================================

Template:           admin_updateEbayCategories.cfm 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               Tony 1/21/14 4:15P Tuesday  
 
Description:        update ebay categories in database after getting a text
                    file from https://docs.google.com/a/buyhardwaresupplies.com/spreadsheet/ccc?key=0AnAj_-V9xk5TdDVlRlpsT1Z1ek1iWldNRzhpUnFYR1E#gid=0 


Notes:              lala must've entered directly into db last time
                    this time I copied from db table and pasted into google 
                    spreadsheet, then manipulated, then downloaded as excel, then 
                    saved as tab delimited. maybe next time read directly from
                    spreadsheet or query a csv
    
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFSETTING requestTimeOut = "3000">

<CFSET fileToRead = "e:\sites\buyHardwareSupplies\testData\ebay\categories\newEbayCategoryIDs.txt.tab">
<CFFILE ACTION="READ" FILE="#fileToRead#" VARIABLE="file_statement">


<CFLOOP index="record" list="#file_statement#" delimiters="#chr(10)##chr(13)#">

    <CFIF IsNumeric(Left(ListGetAt(record,1,chr(9)),1))>
        <CFQUERY NAME="q_insertOrUpdate" DATASOURCE="#application.bhs_inventory1#">
            SELECT *
            FROM tb_merchCls_marketing
            WHERE merchCls_id = '#ListGetAt(record,1,chr(9))#' 
        </CFQUERY>
        <CFIF q_insertOrUpdate.RecordCount GT 0>
            <CFQUERY NAME="u_categories" DATASOURCE="#application.bhs_inventory1#">
                UPDATE tb_merchCls_marketing
                SET 
                    merchCls_desc       = '#ListGetAt(record,2,chr(9))#',
                    vc_ebay_categoryID  = '#ListGetAt(record,3,chr(9))#'
                
                WHERE merchCls_id = '#ListGetAt(record,1,chr(9))#'
            </CFQUERY>
            <cfoutput>#ListGetAt(record,1,chr(9))#,#ListGetAt(record,2,chr(9))#,#ListGetAt(record,3,chr(9))#<br /></cfoutput>
        <CFELSE>
            <CFQUERY NAME="i_categories" DATASOURCE="#application.bhs_inventory1#">
                INSERT tb_merchCls_marketing(
                    merchCls_id,
                    merchCls_desc,
                    vc_ebay_categoryID  
                )
                VALUES(
                   '#ListGetAt(record,1,chr(9))#',
                   '#ListGetAt(record,2,chr(9))#',
                   '#ListGetAt(record,3,chr(9))#'
                )
            </CFQUERY>
            <cfoutput>#ListGetAt(record,1,chr(9))#,#ListGetAt(record,2,chr(9))#,#ListGetAt(record,3,chr(9))#<br /></cfoutput>
    
        </CFIF>
    </CFIF>
</CFLOOP>


