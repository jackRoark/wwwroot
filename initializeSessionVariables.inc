<!--- ==========================================================================

Template:           initializeSessionVariables.inc
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               networkPackaging.com
Date:               8/31/2003

Description:        

Notes:              if no cookie
                        initialize
                        set cookie
                        set custID
                    if no session
                        initialize
                        set cookie


=========================================================================== --->
<CFSCRIPT>
    SESSION.email = "";
    SESSION.email1 = "";
    SESSION.email2 = "";
    SESSION.password1  = "";
    SESSION.password2 = "";
    SESSION.firstName = "";
    SESSION.lastName = "";
    SESSION.phone = "";
    SESSION.fax = "";
    
    SESSION.custid   = "";
    SESSION.firstname = "";
    SESSION.isloggedin = "false";
    
    SESSION.b_nameFirst = "";
    SESSION.b_namelast  = "";
    SESSION.b_company   = "";
    SESSION.b_address1 = "";
    SESSION.b_address2 = "";
    SESSION.b_city = "";
    SESSION.b_state = "";
    SESSION.b_zipcode = "";
    
    SESSION.s_nameFirst = "";
    SESSION.s_nameLast = "";
    SESSION.s_company = "";
    SESSION.s_address1 = "";
    SESSION.s_address2  = "";
    SESSION.s_city  = "";
    SESSION.s_state = "NY";
    SESSION.s_zipcode = "";
    
    SESSION.ccnumber = "";
    SESSION.cctype = "";
    SESSION.ccmonth = "";
    SESSION.ccyear = "";
    
    SESSION.ponumber = "";
    SESSION.specialInstructions = "";
        
    SESSION.planet = "";
    
    //grab these now 
    //SESSION.userAgent   = "";    
    SESSION.referer     = "";    
    
    SESSION.view     = "gridView";    
    
    SESSION.shippingSpeed   = "standard";
    
    SESSION.marketing   = "";    
</CFSCRIPT>