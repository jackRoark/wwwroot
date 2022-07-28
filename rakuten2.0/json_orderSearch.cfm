<!--- ==========================================================================

   Template:    json_orderSearch.cfm
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    rak
       Date:    8/31/19 12:27P Saturday

Description:    no square brackets on order apis?                
                
      Notes:                    
                    
=========================================================================== --->
<CFOUTPUT><!--- 
{
    "query": {
        "shopKey": {
            "marketplaceIdentifier": "us",
            "shopUrl": "jejco"
        },
        "createdAfter" : "2020-06-17T00:23:00.000Z",
        "createdBefore": "2020-06-19T00:59:00.000Z",
        "orderStatus": [
            "Complete" <!--- ****************** --->
            <!--- "NotShipped" ****************** --->
        ]
    },
    "sortOrder": "DESC",
    "returnOrderDetail": true
} --->

<!--- 
{
    "query": {
        "shopKey": {
            "marketplaceIdentifier": "us",
            "shopUrl": "us-test-shop"
        },
        "createdAfter": "2018-01-01T09:00:00.000Z",
        "createdBefore": "2018-09-30T00:00:00.000Z",
        "orderStatus": [
            "NotShipped"
        ]
    },
    "sortOrder": "DESC",
    "maxResultsPerPage": "2"
}--->

 
{
    "query": {
        "shopKey": {
            "marketplaceIdentifier": "us",
            "shopUrl": "jejco"
        },
        "createdAfter": "2020-07-01T09:00:00.000Z",
        "createdBefore": "2020-09-30T00:00:00.000Z",
        "orderNumbers": [
            "0051969-200718-1642386034"
        ]
    },
    "returnOrderDetail": false
}
</CFOUTPUT>
<!--- 
{
    "query": {
        "shopKey": {
            "marketplaceIdentifier": "us",
            "shopUrl": "us-test-shop"
        },
        "createdAfter": "2018-01-01T09:00:00.000Z",
        "createdBefore": "2018-09-30T00:00:00.000Z",
        "orderStatus": [
            "Complete"
        ]
    },
    "sortOrder": "DESC",
    "maxResultsPerPage": "2"
} --->