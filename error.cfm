<!--- ==========================================================================

Template:           error.cfm
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               5/19/2004
                    11/05/17 9:09A Sunday

Description:        what to do when there's an exception

Notes:              see
                    \\thanksgiving06\e_2ndDrive\sites\CFIDE\error.cfm
                    because couldn't get cfadmin to point to
                    \\thanksgiving06\e_2ndDrive\sites\buyhardwaresupplies\error.cfm
                    Tony 12/05/14 3:43P Friday
                    ...because the former is the "oh shit!" error and the latter
                    is defined in Application.cfm?

                    not sending email anymore for now, to relieve stress on
                    server. just redirecting user

					maybe use:
					http://www.raymondcamden.com/2007/12/05/the-complete-guide-to-adding-error-handling-to-your-coldfusion-application

                    11/04/17 2:45A Saturday
                    forget about catching compiler errors, because the page 
                    needs to be running in the first place for it to move to 
                    production

=========================================================================== --->
<CFSAVECONTENT VARIABLE="thisCFsaveContent"><CFOUTPUT>#error.DateTime#|#error.RemoteAddress#|#error.Diagnostics#|#error.template#<!--- |#error.GeneratedContent# --->|~|</CFOUTPUT></CFSAVECONTENT>
<CFFILE ACTION="append" FILE="C:\Z\competitionPricing\log_subscriptionConfirmation_errors.txt" OUTPUT="#thisCFsaveContent#" ADDNEWLINE="yes"> 

<CFIF CGI.REMOTE_ADDR NEQ application.myCurrentIP_att<!---  
  AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_comcast ---> 
  AND CGI.REMOTE_ADDR NEQ application.mamsIP>
  
    <CFOUTPUT>
        exception error from #error.remoteAddress# at #error.dateTime#
    </CFOUTPUT>

<CFELSE>
    <!--- I'm not gonna see this cuz I put Application.cfm back like it was --->
    ERROR!~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~<BR><BR>
    <CFOUTPUT>
        <B>error.Diagnostics: </B>#error.Diagnostics#<BR>
        <B>error.template</B>   #error.template#<BR>
        <B>error.GeneratedContent: </B>#error.GeneratedContent#<BR>
        <B>error.RemoteAddress: </B>#error.RemoteAddress#<BR><BR>
    </CFOUTPUT>
    <B>dumping error:</B><BR>
    <CFDUMP VAR="#error#"></CFDUMP>



<!---         <CF__cartIsCustomer
        	rIsCustomer = "[true|false]"
        	rID = "[integer]">


        <CFMAIL TO="tbilbao@buyhardwaresupplies.com" FROM="foo@bar.com" SUBJECT="exception at BHS" TYPE="HTML">
        <STYLE>
        h4, P, TD, TH{font-family:tahoma;font-size:10px}
        </STYLE>
        <h4>FROM \\thanksgiving06\e_2ndDrive\sites\buyhardwaresupplies\error.cfm</h4>
        <h4>Error variables</h4>
        <p>The exception-handling page specified in the <code>cferror</code> tag <code>template</code> attribute contains one or more error variables. ColdFusion substitutes the value of the error variable when an error displays.</p>
        <p>The following table lists error variables:</p>
        <table width="100%" border="0" cellpadding="4" cellspacing="1">
        <tr valign="top">
        <th>Page type
        </th>
        <th>Error variable
        </th>
        <th>Description
        </th>
        </tr>

        <tr valign="top" bgcolor="##EEEEEE">
        <td colspan="1" rowspan="9"><p>Request and ExcEWRROReption</p>
        </td>
        <td><p style="font-weight:bold">error.diagnostics</p>#error.diagnostics#
        </td>
        <td><p>Detailed error diagnostics from ColdFusion MX.</p>
        </td>
        </tr>
        <tr valign="top">
        <td><p style="font-weight:bold">error.HTTPReferer</p>#error.HTTPReferer#
        </td>
        <td><p>Page from which client accessed link to page where error occurred.</p>
        </td>
        </tr>
        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.template</p>#error.template#
        </td>
        <td><p>Page executing when error occurred.</p>
        </td>
        </tr>
        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.queryString</p>#error.queryString#
        </td>
        <td><p>URL query string of client's request.</p>
        </td>
        </tr>

        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.dateTime</p>#error.dateTime#
        </td>
        <td><p>Date and time when error occurred.</p>
        </td>
        </tr>
        <tr valign="top">
        <td><p style="font-weight:bold">error.browser</p>#error.browser#
        </td>
        <td><p>Browser that was running when error occurred.</p>
        </td>
        </tr>
        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.remoteAddress</p>#error.remoteAddress#
        </td>
        <td><p>IP address of remote client.</p>
        </td>
        </tr>
        <tr valign="top">
        <td><p style="font-weight:bold">error.generatedContent</p>commented out<!---
        #error.generatedContent#--->
        </td>
        <td><p>The content generated by the page up to the point where the error occurred.</p>
        </td>
        </tr>

        <tr valign="top">
        <td><p style="font-weight:bold">error.mailTo</p>#error.mailTo#
        </td>
        <td><p>E-mail address (same as value in <code>cferror.MailTo</code>).</p>
        </td>
        </tr>





        <tr valign="top">
        <td colspan="1" rowspan="4"><p>Exception only</p>
        </td>
        <td><p style="font-weight:bold">error.message</p>#error.message#
        </td>
        <td><p>Error message associated with the exception.</p>
        </td>
        </tr>
        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.rootCause</p>#error.rootCause#
        </td>
        <td><p>Java servlet exception reported by the JVM as the cause of the &quot;root cause&quot; of the exception. This variable is a Java object.</p>
        </td>
        </tr>
        <tr valign="top">
        <td><p style="font-weight:bold">error.tagContext</p><!---
        <CFDUMP VAR="#error.tagContext#">--->
        </td>
        <td><p>Array of structures containing information for each tag in the tag stack. The tag stack consists of each tag that is currently open. </p>
        </td>
        </tr>
        <tr valign="top" bgcolor="##EEEEEE">
        <td><p style="font-weight:bold">error.type</p>#error.type#
        </td>
        <td><p>Exception type. </p>
        </td>
        </tr>
        </table>

        <!---
        <BR><BR>
        <p>In exception error handling pages, you can access the error variables that are also available to the <code>cfcatch</code> tag. See <a  href="tags-a10.htm##wp3395038"><code>cfcatch</code></a> for a description of these variables. To use these variables, prefix them with &quot;cferror.&quot; </p>
        <p><strong>Note: </strong>If <code>type = &quot;exception&quot;</code> you can substitute the prefix <code>cferror</code> for <code>Error</code>; for example, <code>cferror.diagnostics</code>, <code>cferror.mailTo</code>, or <code>cferror.dateTime</code>. </p><
        <h4><center><a href="http://livedocs.macromedia.com/coldfusion/6.1/htmldocs/tags-p24.htm" target="_blank">View comments on LiveDocs</a></center></h4>
        ---><BR>


        	rIsCustomer {#rIsCustomer#}<BR>
        	rID  {#rID#}<BR>
        <CFIF IsDefined("SESSION.email")>
            session.custID {#session.custID#}<BR>
            <CFDUMP VAR="#SESSION#">
        <CFELSE>
            SESSION not defined
        </CFIF>

        </CFMAIL> --->

<!---
<CFLOCATION URL="hardware_supplies.cfm?error=exception3_bhs" ADDTOKEN="No"> --->


</CFIF>
