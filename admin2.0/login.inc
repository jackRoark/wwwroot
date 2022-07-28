<CFIF IsDefined("SESSION.personloggedin") EQ false>
    <CFIF IsDefined("FORM.loginName") EQ true>
        <CFIF FORM.loginName EQ "gloria" OR FORM.loginName EQ "tillie" OR FORM.loginName EQ "harper">
            <CFSET SESSION.personLoggedIn = '#FORM.loginName#'>
            <script type="text/javascript">
                $(function(){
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
<CFELSE>
      <script type="text/javascript" language="javascript">
         $(document).ready(function(){
            $("#id_divLogin").text("Logged in: <CFOUTPUT>#SESSION.personloggedin#</CFOUTPUT>");
         });
      </script>    
</CFIF>  