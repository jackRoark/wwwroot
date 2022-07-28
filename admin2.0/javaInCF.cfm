<cfscript> 
    function GetHostAddress(host) { 

        // Define the function local variables. 
        var iaddrClass=""; 
        var address=""; 

        // Initialize the Java class. 
        iaddrClass=CreateObject("java", "java.net.InetAddress"); 

        // Get the address object. 
        address=iaddrClass.getByName(host); 

        // Return the address 
        return address.getHostAddress(); 
    } 
</cfscript> 

<cfoutput>#gethostaddress("adobe.com")#</cfoutput> 