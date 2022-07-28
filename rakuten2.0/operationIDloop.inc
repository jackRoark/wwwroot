<!--- ==========================================================================

   Template:    operationIDloop.inc 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/28/19 6:44P Wednesday   

Description:    loop through list of operationIDs gottem from all the 202s
                
      Notes:    
                    
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">
<CFSET  thisTemplate = GetFileFromPath(GetCurrentTemplatePath())>
<TITLE><CFOUTPUT>#thisTemplate#</CFOUTPUT></TITLE>
<CFSETTING requestTimeOut = "25200">
<!--- vvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvvv
add/update done. 
now check results in operations 
loop until no longer SUBMITTED nor INPROGRESS --->
<CFSET counterOps = 1>
<CFLOOP LIST="#list_operationIDs#" INDEX="index_thisOperationId" DELIMITERS="|">

    <CFSET cfhttp_productPostPutPutResult = fn_apiRequest("operationGet",  "", index_thisOperationId)>

    <CFSCRIPT>
        thisResult_operation_O = DeserializeJSON(cfhttp_productPostPutPutResult.FileContent);
        thisOperationStatus    = thisResult_operation_O.operations[1].operationStatus;
        thisSubmittedDate      = thisResult_operation_O.operations[1].submittedDate;
        if(StructKeyExists(thisResult_operation_O.operations[1], "completedDate")){
            thisCompletedDate  = thisResult_operation_O.operations[1].completedDate;
        }else{
            thisCompletedDate  = "1988-06-02T11:11:11.111Z";
        }
    </CFSCRIPT>

    <CFSET sleepFactor = 3000>
    <CFLOOP CONDITION = "thisOperationStatus EQ 'SUBMITTED' OR thisOperationStatus EQ 'INPROGRESS'">
        <CFOUTPUT>  
            thisSubmittedDatewaiting #sleepFactor# millisec.<CFSET sleepFactorMinutes = Fix(sleepFactor/60)>(#sleepFactorMinutes# sec.) 
            because operation status is: #thisOperationStatus# on #index_thisOperationId# #Chr(10)#
        </CFOUTPUT>
        <CFFLUSH>
        <CFSCRIPT>sleep(sleepFactor);</CFSCRIPT>
        <!--- now try again --->
        <CFSET cfhttp_productPostPutPutResult = fn_apiRequest("operationGet",  "", index_thisOperationId)>
        <CFSCRIPT>
            thisResult_operation_O = DeserializeJSON(cfhttp_productPostPutPutResult.FileContent);
            thisOperationStatus  = thisResult_operation_O.operations[1].operationStatus;
        </CFSCRIPT>
        <CFSET sleepFactor = sleepFactor * 3>
    </CFLOOP>

    <CFSCRIPT>
        thisSubmittedCount   = thisResult_operation_O.operations[1].submittedCount;
        thisSuccessCount     = thisResult_operation_O.operations[1].successCount; 
        struct_badSKUs            = thisResult_operation_O.operations[1].errors.specific;
        thisstructKeyList         = structKeyList(struct_badSKUs, "','")  ;
        badSKUs_singleQuotedComma = "'" & thisstructKeyList & "'";
    </CFSCRIPT>
    <CFIF counterOps EQ 1>
        <BR>
        <TEXTAREA ONCLICK="this.select()" STYLE="font-size:12px;font-family:tahoma;width:350;height:250;background-color:aliceblue;border:2px solid navy" READONLY>
    </CFIF>    
    <CFIF thisSubmittedCount NEQ thisSuccessCount>
        <CFOUTPUT>
            #counterOps#.) 
            #thisOperationStatus# <!--- --structCount struct_badSKUs: #StructCount(struct_badSKUs)# --->#thisSuccessCount#/#thisSubmittedCount# were good<!--- 
            #badSKUs_singleQuotedComma# #Chr(10)# --->
            <CFLOOP collection="#struct_badSKUs#" item="key">
                 #key# #struct_badSKUs[key][1].longMessage#<!---  #Chr(10)#
                 (#struct_badSKUs[key][1].shortMessage#) #Chr(10)# --->
            </CFLOOP><!--- 
            ============================================= --->
        </CFOUTPUT>
    <CFELSE>
        <CFOUTPUT>
            #counterOps#.) #thisOperationStatus#: #thisSuccessCount#/#thisSubmittedCount# were good. <!--- <B>#thisSubmittedDate#</B> #dateTimeFormat(thisSubmittedDate, "yyyy.MM.dd HH:nn:ss")#|#dateTimeFormat(thisCompletedDate, "yyyy.MM.dd HH:nn:ss")#:  --->#DateDiff("s", dateTimeFormat(thisSubmittedDate, "yyyy.MM.dd HH:nn:ss"), dateTimeFormat(thisCompletedDate, "yyyy.MM.dd HH:nn:ss"))# sec
        </CFOUTPUT>
    </CFIF>    
    <CFIF counterOps EQ ListLen(list_operationIDs,"|")>
        </TEXTAREA><BR>
    </CFIF>    
    <CFSET counterOps ++>

</CFLOOP>
    <SPAN class="color:darkgreen;font-weight:bold;font-size:bigger">TASK COMPLETED!</SPAN><BR>
    IM Tony results in blue box<BR>