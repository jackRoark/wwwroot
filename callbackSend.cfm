
<cfsavecontent variable="xml_request">
<?xml version="1.0"?>
<dce>
  <request>
    <authentication>
      <username>tbilbao@buyhardwaresupplies.com</username>
      <password>Bilbao</password>
    </authentication>
    
    <action>getSuppliers</action>
    <retailer_id>1990052</retailer_id>
  </request>
</dce>
</cfsavecontent>
<cfhttp url="http://buyhardwaresupplies.com/callback.cfm" method ="POST" throwonerror="yes"> 
    <cfhttpparam name="name" type="XML" value="#Trim(xml_request)#"> 
</cfhttp> 