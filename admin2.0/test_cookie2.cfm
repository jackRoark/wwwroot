login for admin2.0
8/27/25


<CFINCLUDE TEMPLATE="/notPublic.inc">
<TITLE><CFOUTPUT>#GetFileFromPath(GetCurrentTemplatePath())#</CFOUTPUT></TITLE>
<CFSET sku = "116">


<CFIF IsDefined("SESSION.personloggedin") EQ false>
    <CFIF IsDefined("FORM.loginName") EQ true>
        <CFIF FORM.loginName EQ "gloria" OR FORM.loginName EQ "tillie" OR FORM.loginName EQ "harper">
            <CFSET SESSION.personLoggedIn = '#FORM.loginName#'>
            one

            <script type="text/javascript">
                $(function()
                {
                    $("#id_divLogin").text("<CFOUTPUT>#FORM.loginName#</CFOUTPUT> is logged in");   
                });
            </script>



        <CFELSE>
            <FORM method=post>
                <INPUT type=text value="try again!" name="loginName" ID="id_loginName" style=color:red onclick=this.select()>
            </FORM>
        </CFIF>
    <CFELSE>
        <FORM method=post>
            <INPUT type=text value="login now, pls" name="loginName" ID="id_loginName" onclick=this.select()>
        </FORM>
    </CFIF> 
<CFELSE>two
      <script type="text/javascript" language="javascript">
         $(document).ready(function() {
            $("#id_divLogin").text("Logged in: <CFOUTPUT>#SESSION.personloggedin#</CFOUTPUT>");
         });
      </script>
    
</CFIF>       


<!--- 


<CFIF IsDefined("SESSION.loginName") EQ false>
    <FORM method=post>
        <INPUT type=text value="login now, pls" name="loginName" ID="id_loginName" onclick=this.select()>
    </FORM>
<CFELSE>

</CFIF>    

  --->