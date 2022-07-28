<!--- ==========================================================================

   Template:    description_1.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rakuten2.0
       Date:    9/14/18 5:30P Friday

Description:    html for desc
                
      Notes:    from description_12.1.cfm
                                   
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<style>BODY{    font-family: Montserrat,BlinkMacSystemFont,-apple-system,Segoe UI,Roboto,Oxygen,Ubuntu,Cantarell,Fira Sans,Droid Sans,Helvetica Neue,Helvetica,Arial,sans-serif;}</style>
        
<FORM method="post">
    <INPUT type="submit" name="engage" value="description_1">
</FORM>
<CFIF IsDefined("FORM.engage")>

    <CFSETTING requestTimeOut = "72000"><!--- 20 hours --->
    <CFQUERY NAME="q_description_1" DATASOURCE="#application.bhs_inventory1#">
        SELECT 
            tbrc.vc_sku                 AS thisSKU, 
            tbrt.vc_title_fixedOver80   AS thisTitle, 
            tbrt.omtext1                AS thisOMtext1, 
            tbrt.omtext2                AS thisOMtext2
        FROM 
            tb_rakConsoleAdd tbrc

        INNER JOIN 
            tb_rakutenTitle tbrt
        ON 
            tbrc.vc_sku = tbrt.vc_sku

        -- when doing just new ones
        -- INNER JOIN 
        --     tb_canceledNew_admin tbcn
        -- ON 
        --     tbrc.vc_sku = tbcn.in_aceNumber

        WHERE 
            -- tbrc.descrIPTION_1 IS NULL 
        -- AND
        --     tbcn.dt_dateUpdated > '9/13/18'\
        ORDER BY name   

    </CFQUERY>

    <CFLOOP query="q_description_1">
        <CFSCRIPT>
            titleLeft     = '<SPAN style=font-size:135%;font-weight:bold>';     
            titleProper   = '#thisTitle#';
            titleRight    = '</SPAN><BR><BR>';
            
            soldAsLeft    = '<BR><B>SOLD AS</B><BLOCKQUOTE>';


            if(thisOMtext1 NEQ '' AND thisOMtext2 NEQ ''){
                soldAsProper  = '#thisOMtext1#' & ' (' & '#thisOMtext2#' & ')';
            }else if (thisOMtext1 NEQ ''){
                soldAsProper  = '#thisOMtext1#'                               ;
            }else if (thisOMtext2 NEQ ''){
                soldAsProper  =                          '#thisOMtext2#'      ;
            }else{
                soldAsProper  = 'abort';
            } 

            soldAsRight   = '</BLOCKQUOTE><BR>';
            
            bulletsLeft   = '<B>PRODUCT DETAILS</B><BR><BR><UL>';  
            bulletsProper = '';    
            bulletsRight  = '</UL><BR><BR>';   

        </CFSCRIPT>
        <CFQUERY NAME="q_bullets" DATASOURCE="#application.bhs_inventory1#">
            SELECT vc_bulletText
            FROM tb_longDesc2_amz
            WHERE vc_sku = '#thisSKU#'
            ORDER BY ti_sequenceNumber
        </CFQUERY>
        <CFIF q_bullets.RecordCount GT 0>
            <CFOUTPUT query="q_bullets">
                <CFSCRIPT>
                    bulletsProper = bulletsProper & "<LI>" & vc_bulletText & "</LI>";
                </CFSCRIPT>
            </CFOUTPUT>
        <CFELSE>
            no bullets in tb_longDesc2_amz for:  <CFOUTPUT>#thisSKU#</CFOUTPUT><BR>
            <CFFLUSH>
            <CFSCRIPT>
                bulletsLeft   = '';
                bulletsRight  = '';
            </CFSCRIPT>
        </CFIF>

        <!--- build it --->
        <CFSCRIPT>
            if (soldAsProper NEQ 'abort'){
                thisDesc =  titleLeft  & titleProper  & titleRight & 
                            soldAsLeft & soldAsProper & soldAsRight & 
                            bulletsLeft & bulletsProper & bulletsRight;
            }else{
                thisDesc =  titleLeft  & titleProper  & titleRight & 
                            bulletsLeft & bulletsProper & bulletsRight;
            }
        </CFSCRIPT><!--- 
        <CFOUTPUT><HR>#thisSKU#<BR>#thisDesc#</CFOUTPUT> ---><!--- 
        <CFOUTPUT><HR>#thisSKU#<BR>#htmlEditFormat(thisDesc)#</CFOUTPUT> --->

        
        <CFQUERY DATASOURCE="#application.bhs_inventory1#">
            UPDATE tb_rakConsoleAdd
            SET description_1 = '#thisDesc#'
            WHERE vc_sku = '#thisSKU#'
        </CFQUERY>
        <CFOUTPUT>#thisSKU#</CFOUTPUT><BR>
    </CFLOOP>   
    done: <CFOUTPUT>#q_description_1.RecordCount#</CFOUTPUT>

<CFELSE>
    nothing submitted yet <CFOUTPUT>#Now()#</CFOUTPUT>
</CFIF>