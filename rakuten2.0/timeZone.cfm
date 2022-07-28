<cfscript>
tz=createObject("java","java.util.TimeZone").getDefault();
tzName=tz.getDisplayName(true,tz.LONG);
writeoutput("tz:=#tzName#");
</cfscript>