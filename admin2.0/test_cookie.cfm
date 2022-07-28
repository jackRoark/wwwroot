
<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>

<CFSET sku = "654">


<CFIF IsDefined("FORM.loginName") EQ true>
    <CFIF FORM.loginName EQ "gloria" OR FORM.loginName EQ "tillie" OR FORM.loginName EQ "harper">
        <!--- 

        login name: <CFOUTPUT>#FORM.loginName#</CFOUTPUT><BR>

        <CFSET one = "APPLICATION.#FORM.loginName#"><BR>
        one: <CFOUTPUT>#one#</CFOUTPUT><BR>

        <CFSET two = " = #sku#"><BR>
        two: <CFOUTPUT>#two#</CFOUTPUT><BR>

        <CFSET three = one & two>><BR>
        three: <CFOUTPUT>#three#</CFOUTPUT><BR> --->


        <!--- this sets the application variable to equal the sku ---><!--- 
        <CFSET Evaluate(#three#)> --->
        <CFSET Evaluate("APPLICATION.#FORM.loginName# = #sku#")>
        <!--- doesn't work
        <CFSET Evaluate('"APPLICATION." & #DE(FORM.loginName)# & " = 654"')>
        <CFSET Evaluate('"APPLICATION." & FORM.loginName & " = 654"')>

        <cfset variables["APPLICATION." & #FORM.loginName#] = "7432" />
        three.5: <cfoutput>#variables["APPLICATION." & FORM.loginName]#</cfoutput> --->


        <!--- after it's been set, you can view ---><!--- 
        <CFSET four = #Evaluate(one)#>
        four: <CFOUTPUT>#four#</CFOUTPUT><BR> --->

        <CFOUTPUT>#Evaluate("APPLICATION.#FORM.loginName#")#</CFOUTPUT>

        <FORM method=post>
            <DIV align=right>
                <INPUT type=text value="<CFOUTPUT>#FORM.loginName#</CFOUTPUT> is logged in" name="loginName" ID="id_loginName" style=color:green;font-weight:bold;border:0px>
            </DIV>
        </FORM>


    <CFELSE><!--- 
        <SCRIPT>id_loginName.value = 'try again!';</SCRIPT> --->
        <FORM method=post>
            <INPUT type=text value="try again!" name="loginName" ID="id_loginName" style=color:red onclick=this.select()>
        </FORM>
    </CFIF>    



<CFELSE>

    <FORM method=post>
        <INPUT type=text value="login now, please" name="loginName" ID="id_loginName" onclick=this.select()>
    </FORM>
    <CFEXIT METHOD="EXITTEMPLATE">
</CFIF>    


