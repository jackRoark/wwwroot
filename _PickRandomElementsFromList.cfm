<!--- REMOVE THIS AND LAST LINE IF USING CF 3.0 --->
<CFSETTING ENABLECFOUTPUTONLY="YES">

<!--- EXAMPLE OF USE

<CF_GetRandomElementsFromList
  LIST="2,4,8,16,32,64,128"
  HOWMANY="2"
  ALIAS="TipOfTheDay"
  SCOPE="Server"
  VARIABLE="TipsToDisplay">

--->

<!--- TAG ATTTRIBUTES --->
<CFPARAM NAME="Attributes.List">
<CFPARAM NAME="Attributes.HowMany" DEFAULT="1">
<CFPARAM NAME="Attributes.Variable" DEFAULT="RandomElements">
<CFPARAM NAME="Attributes.Scope" DEFAULT="Variable">
<CFPARAM NAME="Attributes.Alias" DEFAULT="RandomElementAlias">

<!--- INITIALIZE LOCAL VARIABLES --->
<CFPARAM NAME="Caller.#Attributes.Scope#.#Attributes.Alias#" DEFAULT="#Attributes.List#">
<CFSET Choices = Evaluate("Caller.#Attributes.Scope#.#Attributes.Alias#")>
<CFSET Chosen = "">

<!--- ...IF THERE ARE FEWER CHOICES THAN REQUESTED ELEMENTS, THERE'S NO POINT IN RANDOMIZING ANYTHING --->
<CFIF ListLen(Attributes.List) less than or equal to Attributes.HowMany>
  <CFSET Chosen = Attributes.List>

<!--- ...BUT IF THERE ARE MORE CHOICES THAN REQUESTED ELEMENTS, PICK AT RANDOM --->
<CFELSE>
	<CFLOOP FROM="1" TO="#Attributes.HowMany#" INDEX="This">
    <!--- IF WE'VE USED UP ALL THE CHOICES, "START OVER" --->
		<CFIF ListLen(Choices) is 0>
	    <CFSET Choices = Attributes.List>
    </CFIF>
    <!--- PICK AN ELEMENT IN THE LIST, CONSIDER IT CHOSEN, AND REMOVE IT FROM THE LIST OF CHOICES --->
    <CFSET Random = RandRange(1, ListLen(Choices))>
	  <CFSET Chosen = ListAppend(Chosen, ListGetAt(Choices, Random))>
	  <CFSET Choices = ListDeleteAt(Choices, Random)>
	</CFLOOP>

</CFIF>

<!--- SEND PICKED LIST BACK TO CALLING TEMPLATE --->
<CFSET "Caller.#Attributes.Variable#" = Chosen>
<!--- STORE REMAINING CHOICES AS ALIAS IN SPECIFIED SCOPE --->
<CFSET "Caller.#Attributes.Scope#.#Attributes.Alias#" = Choices>

<!--- REMOVE THIS AND FIRST LINE IF USING CF 3.0 --->
<CFSETTING ENABLECFOUTPUTONLY="NO">