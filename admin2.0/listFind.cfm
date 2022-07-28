<!--- Uses ListFind and ListFindNoCase to see if a substring exists in a list --->
<form action="./listfind.cfm" method="POST">
    <p>Try changing the case in Leary's last name:</p>
    <br><input type="Text" size="25" name="myString" value="Leary">
    <p>Pick a search type:</p>
    <select name="type">
        <option value="ListFind" selected>Case-Sensitive</option>
        <option value="ListFindNoCase">Case-Insensitive</option>
    </select>
    <input type="Submit" value="Search Employee List">
</form>
<!--- wait to have a string for searching defined --->
<cfif structKeyExists(form,"myString") AND structKeyExists(form,"type")><!--- 
    <cfquery name="SearchEmpLastName" datasource="cfdocexamples">
        SELECT FirstName, RTrim(LastName) AS LName, Phone, Department
        FROM Employees
    </cfquery> --->
    <cfset myList = '"asdf","qwer","zxcv","yuio","hjkl"'>
    <!--- Is this case-sensitive or case-insensitive searching --->
    <cfif form.type EQ "ListFind">
        <cfset temp = ListFind(myList, form.myString)>
        <cfif temp EQ 0>
            <h3>An employee with that exact last name was not found</h3>
        <cfelse>
            <cfoutput>
                <p>Employee #ListGetAt(ValueList(SearchEmpLastName.FirstName), temp)#
                #ListGetAt(ValueList(SearchEmpLastName.LName), temp)#, of the
                #ListGetAt(ValueList(SearchEmpLastName.Department), temp)# Department,
                can be reached at #ListGetAt(ValueList(SearchEmpLastName.Phone),
                temp)#.</p>
                <p>This was the first employee found under this case-sensitive last name
                search.</p>
            </cfoutput>
        </cfif>
    <cfelse>
        <cfset temp = ListFindNoCase(myList, form.myString)>
        <cfif temp EQ 0>
            <h3 style="color:red">An employee with that exact last name was not found</h3>
        <cfelse>
            <cfoutput>
                <p>Employee #ListGetAt(ValueList(SearchEmpLastName.FirstName), temp)#
                #ListGetAt(ValueList(SearchEmpLastName.LName), temp)#, of the
                #ListGetAt(ValueList(SearchEmpLastName.Department), temp)#
                Department, can be reached at
                #ListGetAt(ValueList(SearchEmpLastName.Phone), temp)#.</p>
                <p>This was the first employee found under this case-insensitive last
                name search.</p>
            </cfoutput>
        </cfif>
    </cfif>
</cfif>

