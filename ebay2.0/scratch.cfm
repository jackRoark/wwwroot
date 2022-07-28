
<CFSET var_jsonReceived = '{"errors":[{"errorId":25001,"domain":"API_INVENTORY","subdomain":"Selling","category":"SYSTEM","message":"A system error has occurred."}]}'>
<CFSET jsonDeserialized = deserializeJSON(var_jsonReceived)>

<CFDUMP VAR="#var_jsonReceived#" EXPAND="yes">
<CFDUMP VAR="#jsonDeserialized#" EXPAND="yes">
<CFOUTPUT>#jsonDeserialized.errors[1].errorId#</CFOUTPUT>