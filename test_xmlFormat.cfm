<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<!--- ==========================================================================

Template:           asdf.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/6/2004 

Description:        

Notes:              
                        
=========================================================================== --->
<CFSET string1 = '"HY-KO" SELF-ADHESIVE'>
<CFSET string2 = "Body of element with 9' <, >, "" and & goes here.">
<CFSET string3 = "è">
<CFSET string4 = "Multi-purpose">
<CFOUTPUT>
xml format for stirng1: #XMLFormat(string1 & "~" & string2)#<BR>
xml format: #XMLFormat(string1 & "~" & string2)#<BR>
xml format è: #XMLFormat(string3)#<BR>
xml format -: #XMLFormat(string4)#<BR>
url endodedl: #URLEncodedFormat(string1)#<BR>
HTML: #URLEncodedFormat(string1)#<BR>

string1
</CFOUTPUT> 
&#8217;
<HR>&#39;&#8217;
<BR>
&quot;&quo;

(&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;&#39;)
reater than symbol (>)<BR>
<BR>
<BR>
&gt;<BR>
<BR>
Less than symbol (<)<BR>
<BR>
<BR>
&lt;<BR>
<BR>&shy;
Single-quotation mark (')<BR>
<BR>
<BR>
&apos;<BR>
<BR>
Double-quotation mark (")<BR>
<BR>
<BR>
&quot;<BR>
<BR>
Ampersand symbol (&)<BR>
<BR>
<BR>
&amp;<BR>
<BR>
Carriage return (but not line feed)<BR>
<BR>
<BR>
Removed from the text.<BR>
<BR>
High ASCII characters in the range 128-255.<BR>
<BR>
<BR>
Replaced by unicode escape sequence; for example, É (capital E with an Acute symbol) is replaced by &#xc9;.<BR>

<CFSET tmpVar = "asdf. 4, 617.970.8111, 6517-654-654">
                    <cfset tmpVar = REReplace(tmpVar, "[\.][^a-zA-Z0-9_-]", "~", "ALL")>
                    
                    <CFOUTPUT>#tmpVar#</CFOUTPUT>