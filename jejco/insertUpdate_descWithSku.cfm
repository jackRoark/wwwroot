<CFIF IsDefined("FORM.textArea_longDesc")>
    <CFSET array_bullets = ListToArray(FORM.textArea_longDesc,#chr(13)#)>
    <cfdump var="#array_bullets#" />
    <CFSET counter = 0>
    <CFLOOP FROM="1" TO="#ArrayLen(array_bullets)#" INDEX="i">

        <CFSET thisSequenceNumber = i><!--- mess with this to manipulate order of bullets (longest desc on top, obscure bullets on bottom, etc. NO..do that in the output) --->
        <CFSET thisBullet = Trim(array_bullets[i])>


        <CFIF Len(thisBullet) GT 0>
            <CFQUERY name="q_exists_longDesc_jejco" DATASOURCE="#application.bhs_inventory1#">
                SELECT TOP 1 *
                FROM tb_longDesc_jejco
                WHERE ti_descNumber = '#FORM.input_descNumber#'
                AND ti_sequenceNumber = '#thisSequenceNumber#'
            </CFQUERY>
            <!--- insert or update? --->
            <CFIF q_exists_longDesc_jejco.RecordCount IS 0>
                <CFQUERY name="q_i_longDesc_jejco" DATASOURCE="#application.bhs_inventory1#">
                    INSERT INTO tb_longDesc_jejco(
                        ti_descNumber,
                        ti_sequenceNumber,
                        vc_bulletText
                    )
                    VALUES(
                        '#FORM.input_descNumber#',
                        '#thisSequenceNumber#',
                        '#thisBullet#'
                    )
                </CFQUERY>
            <CFELSE>
                <CFQUERY name="q_u_longDesc_jejco" DATASOURCE="#application.bhs_inventory1#">
                    UPDATE tb_longDesc_jejco
                    SET vc_bulletText = '#thisBullet#'
                    WHERE ti_descNumber = '#FORM.input_descNumber#'
                    AND ti_sequenceNumber = '#thisSequenceNumber#'
                </CFQUERY>
            </CFIF>
            <CFSET counter = counter + 1>
        </CFIF>
    </CFLOOP>
</CFIF>    
<FORM NAME="form_getQytsDesc" METHOD="post">
    <INPUT NAME="input_descNumber" value="desc number" onclick=this.select()><BR>

    <TEXTAREA
        NAME="textArea_longDesc"
        CLASS="textAreaa"
        ONCLICK="javascript:this.select()"
        ONPASTE="var e=this; setTimeout(function(){form_getQytsDesc.submit();}, 4);"
        style="width:500;height:500"></TEXTAREA>