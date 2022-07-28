<!--- ==========================================================================

Template:           forceLogin.inc 
Author:             Tony Bilbao (tbilbao@BuyHardwareSupplies.com)
Site:               BuyHardwareSupplies.com 
Date:               8/30/2004

Description:        force user to log in to see contents of this page 

Notes:              
                        
=========================================================================== --->
<CFIF CGI.query_string NEQ "">
    <CFSET queryString = "?" & CGI.query_string>
<CFELSE>
    <CFSET queryString = "">
</CFIF>
<CFSET thisFile     = GetFileFromPath(GetTemplatePath())>
<CFSET thisTemplate = thisFile & queryString>

<CFIF FindNoCase("template_yourAccount",  thisTemplate)>
    <CFSET checkoutOrYourAccount = "yourAccount">
<CFELSEIF FindNoCase("template_checkout",  thisTemplate)>
    <CFSET checkoutOrYourAccount = "checkout">
<CFELSE>
    ERROR
</CFIF>
<CFIF debug><CFOUTPUT><SPAN CLASS="content">
<B>thisFile</B> (#thisFile#)<BR>
<B>thisTemplate</B> (#thisTemplate#)<BR>
<B>checkoutOrYourAccount</B> (#checkoutOrYourAccount#)<BR>
<B>referer</B> (#CGI.http_referer#)<BR></SPAN>
</CFOUTPUT></CFIF>



<CFIF NOT SESSION.isLoggedIn>

    <!---new user--------------------------------------------------------------------------------->
    
	<!---if going from chekcout1 to checkout1.5--->
    <CFIF IsDefined("FORM.text_email1")><CFIF debug>a1</CFIF>
        <CFQUERY Name="rsUserName" Datasource="#dsnCart#">
            SELECT pk_customer_id 
            FROM tb_customers
            WHERE vc_username = '#FORM.text_email1#'
        </CFQUERY>               
        <!---if username available --->
        <CFIF rsUserName.recordCount IS 0><CFIF debug>a2</CFIF>
            <!---store form field from previous template, checkout1--->
            <CFSET SESSION.email1 = FORM.text_email1>
            <!---show next template in login process--->
            <CFSET include = "checkOut15.inc">
         <CFELSE><CFIF debug>a3</CFIF>
            <CFSET errorMessage = error_emailAlreadyInDB>
            <!---stick this email in returning user box and set this one (new) to blank--->
            <CFSET SESSION.email = FORM.text_email1>
            <CFSET SESSION.email1 = "">
            <CFSET include = "checkOut1.inc">
        </CFIF><!---
    </CFIF>
    --->
    
	<!---if going from checkout1.5 to checkout2--->
    <CFELSEIF IsDefined("FORM.text_email2")><CFIF debug>b1</CFIF>
        <CFIF SESSION.email1 EQ FORM.text_email2><CFIF debug>b2</CFIF>
            <!---grab from previous template--->
            <CFSCRIPT>
    			SESSION.email2      = LCase(FORM.text_email2);
    			SESSION.password1   = FORM.password_password1;
    			SESSION.password2   = FORM.password_password2;
    			SESSION.firstName   = makeTitleCase(FORM.text_firstName);
    			SESSION.lastName    = makeTitleCase(FORM.text_lastName);
    			SESSION.phone       = FORM.text_phone;/*
    			SESSION.fax         = FORM.text_fax;*/
                //now make email email2 for checkout1 returning user, and blank the new user
                SESSION.email       = SESSION.email2;
                SESSION.email1      = "";
            </CFSCRIPT>
			<!---record account info, get firstName, custID for use later in yourAccount--->
            <!---MOVE TO "if going from checkout2 to checkout3"--->
<!---                            <CF__cartLogin  
                                pUserName   = "#SESSION.email#"
                                pPassword1  = "#SESSION.password1#"
                                pPassword2  = "#SESSION.password2#"                
                                    pFirstName  = "#SESSION.firstName#"
                                    pLastName   = "#SESSION.lastName#"
                                    pPhone      = "#SESSION.phone#"
                                    pFax        = "#SESSION.fax#"
                                pLoginType  = "new"
                                rCustomerID = ""
                                rSuccess    = [true|false]
                                rWarning    = "">
                            <CFIF NOT rSuccess><CFOUTPUT>#rWarning#</CFOUTPUT></CFIF>
                			<CFSET SESSION.custID = rCustomerID>
                			<CFQUERY NAME="q_firstName" DATASOURCE="#application.np2003cart1#">
                				SELECT vc_firstName
                				FROM tb_customers
                				WHERE pk_customer_id = #rCustomerID#            
                			</CFQUERY>
                			<CFSET SESSION.firstName   = q_firstName.vc_firstName>--->
            <!---show next template in login process--->
            <CFSET include = "checkOut2.inc">
		<CFELSE><CFIF debug>b2</CFIF>
			<!---go back to checkout1 with message--->
            <CFSET errorMessage = error_emailsDontMatch>
            <!---want email1 to appear in returning and make sure email is blank--->
            <CFSET SESSION.email = "">
            <CFSET include = "checkOut1.inc">
    	</CFIF><!---
    </CFIF>--->
    
    
	<!---if going from checkout2 to checkout3--->
    <CFELSEIF IsDefined("text_b_nameFirst")><CFIF debug> c1$</CFIF>
        <!---grab from previous template--->
        <CFSCRIPT>
    		SESSION.b_nameFirst     = FORM.text_b_nameFirst;
    		SESSION.b_namelast      = FORM.text_b_nameLast;
    		SESSION.b_company       = FORM.text_b_company;
    		SESSION.b_address1      = FORM.text_b_address1;
    		SESSION.b_address2      = FORM.text_b_address2;
    		SESSION.b_city          = FORM.text_b_city;
    		SESSION.b_state         = FORM.select_b_state;
    		SESSION.b_zipcode       = FORM.text_b_ZIPcode;
    		
    		if (IsDefined("checkbox_usebilling")){
    			SESSION.s_nameFirst     = FORM.text_b_nameFirst;
    			SESSION.s_nameLast      = FORM.text_b_nameLast;
    			SESSION.s_company       = FORM.text_b_company;
    			SESSION.s_address1      = FORM.text_b_address1;
    			SESSION.s_address2      = FORM.text_b_address2;
    			SESSION.s_city          = FORM.text_b_city;
    			SESSION.s_state         = FORM.select_b_state;
    			SESSION.s_zipcode       = FORM.text_b_ZIPcode;
    		}else{
    			SESSION.s_nameFirst     = FORM.text_s_nameFirst;
    			SESSION.s_nameLast      = FORM.text_s_nameLast;
    			SESSION.s_company       = FORM.text_s_company;
    			SESSION.s_address1      = FORM.text_s_address1;
    			SESSION.s_address2      = FORM.text_s_address2;
    			SESSION.s_city          = FORM.text_s_city;
    			SESSION.s_state         = FORM.select_s_state;
    			SESSION.s_zipcode       = FORM.text_s_ZIPcode;
    		}
    		
    		SESSION.ccnumber        = FORM.ccNumber;
    		SESSION.ccmonth         = FORM.ccMonth;
    		SESSION.ccyear          = FORM.ccYear;
    		
    		SESSION.ponumber            = "";
    		SESSION.specialInstructions = "";
        </CFSCRIPT>
        <!---now it's safe to....(before this was in "if going from checkout1.5 to checkout2"
        move here so user's email won't be used if he quits at chekcout 2 --->
        <!---record account info, get firstName, custID for use later in yourAccount....and log in user--->
        <CF__cartLogin  
            pUserName   = "#SESSION.email#"
            pPassword1  = "#SESSION.password1#"
            pPassword2  = "#SESSION.password2#"                
                pFirstName  = "#SESSION.firstName#"
                pLastName   = "#SESSION.lastName#"
                pPhone      = "#SESSION.phone#"
                pFax        = "#SESSION.fax#"
            pLoginType  = "new"
            rCustomerID = ""
            rSuccess    = [true|false]
            rWarning    = "">
        <!---if rSuccess is false, session is no longer holding variables needed for _cartLogin (session expired) ... but now that there's a redirect after 20 min., this is not really needed anymore --->
        <CFIF NOT rSuccess>
			<!---go back to checkout1 with message--->
            <CFSET errorMessage = error_sessionTimedOut>
            <CFSET include = "checkOut1.inc">
        <CFELSE>
            <CFSET SESSION.custID = rCustomerID>
            <CFQUERY NAME="q_firstName" DATASOURCE="#application.np2003cart1#">
                SELECT vc_firstName
                FROM tb_customers
                WHERE pk_customer_id = #rCustomerID#            
            </CFQUERY>
            <CFSET SESSION.firstName   = q_firstName.vc_firstName>
    		<!---log in user--->
    		<CFSET SESSION.isLoggedIn = true>
            <!---show next template in login process--->
            <CFSET include = "checkOut3.inc">
        </CFIF>
	<!---if going from checkout3 to thankYou or yourAccount--->
    <CFELSEIF IsDefined("hidden_buttonCheckout3Clicked")><CFIF debug> d1</CFIF>
		<!---show thankYou or yourAccount--->
        <CFIF checkoutOrYourAccount IS "checkout"><CFIF debug> d2</CFIF>
            <CFSET include = "thankYou.inc">
        <CFELSEIF checkoutOrYourAccount IS "yourAccount"><CFIF debug> d3</CFIF>
            <CFSET include = "ya_home.inc">
        <CFELSE>
            <CFIF debug>d4</CFIF>
        </CFIF>
    
    
    
    
    <!---returning user--------------------------------------------------------------------------->
	<!---if going from checkout1 to anywhere--->
    <CFELSEIF IsDefined("FORM.text_email")><CFIF debug> e1</CFIF>
        <!---store form field from previous template, checkout1--->
        <CFSET SESSION.email    = FORM.text_email>
        <CFSET SESSION.password = FORM.password_password>
    	<!---do - check log info--->
        <CF__cartLogin  
            pUserName   = "#SESSION.email#"
            pPassword1  = "#SESSION.password#"
            pPassword2  = ""
            pLoginType  = "return"
            rCustomerID = ""
            rSuccess    = [true|false]
            rWarning    = "">
        <CFIF rSuccess><CFIF debug>e2</CFIF> 
    	    <!---log in user, store everything in session for checkout3 and yourAccount--->
    		<CFSET SESSION.isLoggedIn = true>
            <CFSET SESSION.custID = rCustomerID>
            <CFQUERY NAME="q_firstName" DATASOURCE="#application.np2003cart1#">
                SELECT vc_firstName, vc_lastName, vc_phone, vc_fax
                FROM tb_customers
                WHERE pk_customer_id = #rCustomerID#            
            </CFQUERY>
            <CFSET SESSION.firstName    = q_firstName.vc_firstName>
            <CFSET SESSION.lastName     = q_firstName.vc_lastName>
            <CFSET SESSION.phone        = q_firstName.vc_phone>
            <CFSET SESSION.fax          = q_firstName.vc_fax>
            
            <CF__cartCustomerInfo
                Type        = "billing"
                Method      = "extract">
                
                <CFSET SESSION.b_nameLast  = nameLast> 
                <CFSET SESSION.b_nameFirst = nameFirst> 
                <CFSET SESSION.b_address1  = address1> 
                <CFSET SESSION.b_address2  = address2> 
                <CFSET SESSION.b_city      = city> 
                <CFSET SESSION.b_state     = state> 
                <CFSET SESSION.b_zipcode   = zipCode> 
                <CFSET SESSION.b_company   = country> 
            
            <CF__cartCustomerInfo
                Type        = "shipping"
                Method      = "extract">
                    
                <CFSET SESSION.s_nameLast  = nameLast> 
                <CFSET SESSION.s_nameFirst = nameFirst> 
                <CFSET SESSION.s_address1  = address1> 
                <CFSET SESSION.s_address2  = address2> 
                <CFSET SESSION.s_city      = city> 
                <CFSET SESSION.s_state     = state> 
                <CFSET SESSION.s_zipCode   = zipCode> 
                <CFSET SESSION.s_company   = country> 
            
            <CF__cartPaymentInfo
                Method          = 'extract'>
                <CFIF debug><CFOUTPUT><BR>rSuccess #rSuccess#,rWarning (#rWarning#)</CFOUTPUT> </CFIF>
                <CFSCRIPT>
                    SESSION.ccnumber    = cardNumber;
                    SESSION.ccmonth     = expirationMonth;
                    SESSION.ccyear      = expirationYear;
                </CFSCRIPT>
            
            <!---goto destination (to checkout3 if template_checkout or anywhere else if template_yourAccount)--->
            <CFSET include = "#include#">
        <CFELSE><CFIF debug> e3</CFIF>
            <CFSWITCH EXPRESSION="#rWarning#">
                <CFCASE VALUE="Username not available">
                    ERROR--this should've been checked earlier
                </CFCASE>
                <CFCASE VALUE="username did not match">
                    <CFSET errorMessage = error_emailNotInDB>
                </CFCASE>
                <CFCASE VALUE="password did not match">
                    <CFSET errorMessage = error_wrongPassword>
                </CFCASE>
                <CFDEFAULTCASE>
                    <CFOUTPUT>#rWarning#</CFOUTPUT>
                </CFDEFAULTCASE>
            </CFSWITCH>
            <CFSET include = "checkOut1.inc">
        </CFIF>
    
    <CFELSEIF IsDefined("URL.sessionTimedOut")>
        <CFSET errorMessage = error_sessionTimedOut>
        <CFSET include = "checkOut1.inc">

    <!---if going to yourAccount or checkout3 and not coming from within the login process, grab destination, to keep handy even after multiple login steps --->
    <CFELSE><CFIF debug> f1</CFIF> 
        <CFSET SESSION.destination = checkoutOrYourAccount>
        <CFSET include = "checkOut1.inc">
    </CFIF>
    
    
    
<!---else, user is logged in, show content include--->
<CFELSE><CFIF debug> g1</CFIF>
    <CFSET include = "#include#">
</CFIF>