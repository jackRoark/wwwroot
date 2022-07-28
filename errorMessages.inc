<!--- ==========================================================================

Template:           errorMessages.inc 
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               networkPackaging.com
Date:               9/5/2004

Description:        error message used in yourAccount and checkout login 
                    processes

Notes:            
                        
=========================================================================== --->
<CFSCRIPT>
    error_emailAlreadyInDB = "That email address is already in our database.  Are you a returning customer?  Try logging in Under &quot;Returning Customer&quot; or enter a new email address under &quot;New Customer&quot;";
    error_emailNotInDB     = "That email address is not in our database.  Check the email address you entered and try again, or log in under &quot;New Customer.&quot;";
    error_wrongPassword    = '"The password you entered was not valid. Please re-enter your password and try again, or <A HREF=" & ##thisURL## & " CLASS=content>have your password emailed to you</A>."';
    error_emailsDontMatch  = "The email address you re-entered didn't match the first one.  Please make sure the email address you enter on this screen matches the one you enter on the next screen.";
    error_sessionTimedOut  = "For your security, you were automatically logged out after 20 minutes of inactivity.  Please log in again.";  
</CFSCRIPT>