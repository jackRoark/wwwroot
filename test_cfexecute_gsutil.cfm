<!--- ==========================================================================

Template:       alt f a copy esc
Author:         Tony Bilbao (tony@tonybilbao.com) 
Site:           buyhardwaresupplies.com
Date:           ctrl shift M 

Description:    

Notes:          

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">
<TITLE><cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput></TITLE>
<!--- 

<cfexecute name="c:\windows\system32\cmd.exe"
        arguments="/c c:\temp\gsutilTest.bat"
        variable="image"
        timeout="20" />

<cfdump var="#image#"> --->
<!--- 
<CFEXECUTE NAME='c:\WINDOWS\system32\cmd.exe'
                        ARGUMENTS='/c DTSRun /S "(local)" /N "dts_ebay_active3" /G "{CE841C52-2571-4E13-826E-DA380292EAE9}" /E' 
                        TIMEOUT='300'
                        VARIABLE='var_cmdLineResults'>
                    </CFEXECUTE>
                    
                    
                    
                    c:\python27\python C:\gsutil\gsutil ls gs://images7432/
                    
                    
                     --->
                     <!--- 
   <cfset cmd = createObject("java","webcode.util.SystemCommand").init()>
   <cfset command = "c:\temp\gsutilTest.bat -x -j -verbose">
   <cfset result = cmd.execute(command)> --->
   <!--- 
    <cfset cmd = "java -version">
    <cfset runtime = createObject("java", "java.lang.Runtime")>
    <cfset process = runtime.getRuntime().exec(cmd)>
    <cfdump var="#process#"/>   
    --->
   
   <!--- 
   <cfoutput>
       Command: #result.getCommand()#<br />
       ExitValue: #result.getExitValue()#<br />
       Error Output: #result.getErrorOutput()#<br />
       Standard Output: #result.getStandardOutput()#<br />
   </cfoutput>
                      --->
                      
<cfset command = "c:\temp\gsutilTest.bat"> 
<cfset syscmd = createObject("java", "au.com.webcode.util.SystemCommand").init()> 
<cfset result = syscmd.execute(command)>

<cfoutput> 
    Command: #result.getCommand()#<br /> 
    ExitValue: #result.getExitValue()#<br /> 
    Error Output: #result.getErrorOutput()#<br /> 
    Standard Output: #result.getStandardOutput()#<br /> 
</cfoutput> 
- See more at: http://blog.joeydaly.com/replacement-for-cfexecute#sthash.Y0rxB4lu.dpuf
