<!--- ==========================================================================

Template:           admin_udf_createInvoiceNumber.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/3/2005 

Description:        pass in SOA order number to get ace invoice number

Notes:              
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<CFFUNCTION name="createAceInvoiceNumber" returnType="string" access="public"> 
     
    <CFARGUMENT name="arg_SOAorderNumber" type="string" required="Yes">
    
    <CFSET thisSOAorderNumber   = "#ARGUMENTS.arg_SOAorderNumber#">

    <CFSET rsc                  = Left(thisSOAorderNumber,1)>
    
    <CFSET julianDate_order     = Mid(thisSOAorderNumber,2,3)>
    <CFSET julianDate_invoice   = julianDate_order + 1>
    <CFSET julianDate_adjusted  = julianDate_invoice + 1>
    <CFSET invoiceNumber_dateMD   = DateFormat(julianDate_adjusted,"m/d")>
    <CFSET invoiceNumber_dateM  = SpanExcluding(invoiceNumber_dateMD,"/")>
    <CFSET invoiceNumber_dateD  = Reverse(SpanExcluding(Reverse(invoiceNumber_dateMD),"/"))>
    <CFSET invoiceNumber_last2digits = Right(thisSOAorderNumber,2)>
    
    <CFSWITCH EXPRESSION="#invoiceNumber_dateM#">
        <CFCASE VALUE="1"><CFSET invoiceNumber_monthCode ="A"></CFCASE>
        <CFCASE VALUE="2"><CFSET invoiceNumber_monthCode ="B"></CFCASE>
        <CFCASE VALUE="3"><CFSET invoiceNumber_monthCode ="C"></CFCASE>
        <CFCASE VALUE="4"><CFSET invoiceNumber_monthCode ="D"></CFCASE>
        <CFCASE VALUE="5"><CFSET invoiceNumber_monthCode ="E"></CFCASE>
        <CFCASE VALUE="6"><CFSET invoiceNumber_monthCode ="F"></CFCASE>
        <CFCASE VALUE="7"><CFSET invoiceNumber_monthCode ="G"></CFCASE>
        <CFCASE VALUE="8"><CFSET invoiceNumber_monthCode ="H"></CFCASE>
        <CFCASE VALUE="9"><CFSET invoiceNumber_monthCode ="J"></CFCASE>
        <CFCASE VALUE="10"><CFSET invoiceNumber_monthCode ="K"></CFCASE>
        <CFCASE VALUE="11"><CFSET invoiceNumber_monthCode ="L"></CFCASE>
        <CFCASE VALUE="12"><CFSET invoiceNumber_monthCode ="M"></CFCASE>
    <CFDEFAULTCASE><CFSET invoiceNumber_monthCode ="XXX"></CFDEFAULTCASE>
    </CFSWITCH>
    
    <CFSWITCH EXPRESSION="#invoiceNumber_dateD#">
        <CFCASE VALUE="1"><CFSET invoiceNumber_dateCode ="A"></CFCASE>
        <CFCASE VALUE="2"><CFSET invoiceNumber_dateCode ="B"></CFCASE>
        <CFCASE VALUE="3"><CFSET invoiceNumber_dateCode ="C"></CFCASE>
        <CFCASE VALUE="4"><CFSET invoiceNumber_dateCode ="D"></CFCASE>
        <CFCASE VALUE="5"><CFSET invoiceNumber_dateCode ="E"></CFCASE>
        <CFCASE VALUE="6"><CFSET invoiceNumber_dateCode ="F"></CFCASE>
        <CFCASE VALUE="7"><CFSET invoiceNumber_dateCode ="G"></CFCASE>
        <CFCASE VALUE="8"><CFSET invoiceNumber_dateCode ="H"></CFCASE>
        <CFCASE VALUE="9"><CFSET invoiceNumber_dateCode ="J"></CFCASE>
        <CFCASE VALUE="10"><CFSET invoiceNumber_dateCode ="K"></CFCASE>
        <CFCASE VALUE="11"><CFSET invoiceNumber_dateCode ="L"></CFCASE>
        <CFCASE VALUE="12"><CFSET invoiceNumber_dateCode ="M"></CFCASE>
        <CFCASE VALUE="13"><CFSET invoiceNumber_dateCode ="N"></CFCASE>
        <CFCASE VALUE="14"><CFSET invoiceNumber_dateCode ="P"></CFCASE>
        <CFCASE VALUE="15"><CFSET invoiceNumber_dateCode ="R"></CFCASE>
        <CFCASE VALUE="16"><CFSET invoiceNumber_dateCode ="T"></CFCASE>
        <CFCASE VALUE="17"><CFSET invoiceNumber_dateCode ="U"></CFCASE>
        <CFCASE VALUE="18"><CFSET invoiceNumber_dateCode ="W"></CFCASE>
        <CFCASE VALUE="19"><CFSET invoiceNumber_dateCode ="X"></CFCASE>
        <CFCASE VALUE="20"><CFSET invoiceNumber_dateCode ="Y"></CFCASE>
        <CFCASE VALUE="21"><CFSET invoiceNumber_dateCode ="Z"></CFCASE>
        <CFCASE VALUE="22"><CFSET invoiceNumber_dateCode ="0"></CFCASE>
        <CFCASE VALUE="23"><CFSET invoiceNumber_dateCode ="1"></CFCASE>
        <CFCASE VALUE="24"><CFSET invoiceNumber_dateCode ="2"></CFCASE>
        <CFCASE VALUE="25"><CFSET invoiceNumber_dateCode ="3"></CFCASE>
        <CFCASE VALUE="26"><CFSET invoiceNumber_dateCode ="4"></CFCASE>
        <CFCASE VALUE="27"><CFSET invoiceNumber_dateCode ="5"></CFCASE>
        <CFCASE VALUE="28"><CFSET invoiceNumber_dateCode ="6"></CFCASE>
        <CFCASE VALUE="29"><CFSET invoiceNumber_dateCode ="7"></CFCASE>
        <CFCASE VALUE="30"><CFSET invoiceNumber_dateCode ="8"></CFCASE>
        <CFCASE VALUE="31"><CFSET invoiceNumber_dateCode ="9"></CFCASE>
    <CFDEFAULTCASE><CFSET invoiceNumber_monthCode ="YYY"></CFDEFAULTCASE>
    </CFSWITCH>
    
    <CFSET invoiceNumber = "09053" & invoiceNumber_monthCode & invoiceNumber_dateCode & rsc & invoiceNumber_last2digits>


        
    <CFRETURN invoiceNumber> 

</CFFUNCTION>