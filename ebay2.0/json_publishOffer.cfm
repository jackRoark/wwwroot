<!--- ==========================================================================

   Template:    json_publishOffer.cfm 
     Author:    Tony Bilbao (tony@tonybilbao.com) 
    Project:    ebay 2.0
       Date:    8/19/18 9:07P Sunday

Description:    generate json to be used in api_bulkPublishOffer.cfm
                
      Notes:    from json_createOffer.cfm
=========================================================================== --->
<CFINCLUDE TEMPLATE="/notPublic.inc">

<CFOUTPUT>
        {
            "offerId": "#q_iterator.vc_offer_offerID#"
        }
</CFOUTPUT>