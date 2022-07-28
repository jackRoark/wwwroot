
<CFSETTING requestTimeOut = "25200">

<STYLE>
    BODY{font-family:arial;font-size:13px;}
    .merch{font-weight: bold;font-size: smaller;                    padding-top:15px;display: inline-block;}
    .prod{ padding-left:25px;font-size: smaller;font-weight: normal;padding-top:10px;display: inline-block;}
    .item{ padding-left:50px;font-size: smaller;                    padding-top: 2px;display: inline-block;}
    .qty{font-size: smaller;color:gray;padding-top: 5px;display: inline-block}

</STYLE>

<CFQUERY NAME="merchs" DATASOURCE="#application.bhs_inventory1#" cachedWithin = "#CreateTimespan(1,0,60,0)#">
    SELECT DISTINCT
        'nothing' as nothing
        -- ,tb4.vc_sku
        --,tb4.ch_merchClass
        --,tb4.ch_prodGroup
        -- ,tbl.sku
        -- ,tbl.name
        ,tbc.merchID
        --,tbc.prodID
        ,tbc.name_merchOrProd

    FROM 
        tb_rakLiveMinimal tbl

    -- for base_sku <--> vc_sku
    LEFT JOIN 
        tb_rakConsoleAdd tbrc
    ON
        tbl.base_SKU = tbrc.base_SKU

    -- for items in these cats
    LEFT JOIN 
        tb_detail4 tb4
    ON
        tbrc.vc_sku = tb4.vc_sku 

    -- for cats
    LEFT JOIN 
        tb_catsAce tbc
    ON
        tb4.ch_merchClass = tbc.merchID    

    WHERE 
        tbc.merchID IN (
            '868',
            '869',
            '870',
            '873'
            )            
    AND
        tbl.quantity > 10
    AND
        tbc.prodID IS NULL
    ORDER BY 
        tbc.merchID
</CFQUERY>

<!--- loop through all merchs whose skus exist in rak live --->
<CFLOOP QUERY="merchs">
    <cfscript>
        merchName = replaceNoCase(name_merchOrProd, "grills & bbq", "GRILLS & SMOKERS");
        merchName = replaceNoCase(name_merchOrProd, "BBQ TOOLS/PARTS/ACCS", "BBQ TOOLS/PARTS/ACCESSORIES");
    </cfscript>
    <CFOUTPUT><SPAN class="merch">#merchName#</SPAN><BR></CFOUTPUT>

    <!--- get prodGroups under this merch --->
    <CFQUERY NAME="prodGroups" DATASOURCE="#application.bhs_inventory1#"> 
        SELECT name_merchOrProd as prodName, prodID, merchID
        FROM tb_catsAce
        WHERE merchID = #merchID#  
        AND prodID IS NOT NULL 
        AND   name_merchOrProd <> 'CERAMIC GRILLS'   
    </CFQUERY>
    <CFLOOP QUERY="prodGroups">        
        <cfscript>
            prodName = replaceNoCase(prodName, "FRYER PARTS AND ACCES", "FRYER PARTS & ACCESORIES");
        </cfscript>
        <CFOUTPUT><SPAN class="prod">#prodName#</SPAN><BR></CFOUTPUT>

        <!--- get items under this prodGroup --->
        <CFQUERY NAME="items" DATASOURCE="#application.bhs_inventory1#"> 
            SELECT DISTINCT --TOP 5
                tbl.base_SKU, tbl.name as title, tbl.quantity as qty, tb4.ch_merchClass, tb4.ch_prodGroup
            FROM 
                tb_rakLiveMinimal tbl

            INNER JOIN 
                tb_rakConsoleAdd tbrc
            ON
                tbl.base_SKU = tbrc.base_SKU   
                
            INNER JOIN 
                tb_detail4 tb4
            ON
                tbrc.vc_sku = tb4.vc_sku 

            WHERE 
                Cast(tb4.ch_merchClass as real) = cast(#merchID# as real)
                AND
                Cast(tb4.ch_prodGroup as real) = cast(#prodID# as real)
            AND
                tbl.quantity > 10
            ORDER BY 
                tb4.ch_merchClass, tb4.ch_prodGroup, qty desc
        </CFQUERY>
        <CFLOOP QUERY="items">
            <CFOUTPUT><SPAN class="item"><A HREF="https://www.rakuten.com/shop/jejco/product/#base_SKU#/" target="_new">#title#</A></SPAN><SPAN class="qty">&nbsp;&nbsp;(#qty#)</SPAN><BR></CFOUTPUT>
        </CFLOOP>
    </CFLOOP>
    <!--- <CFDUMP VAR="#merchs#" EXPAND="yes"> --->

    
</CFLOOP>


<script>
jQuery('a[target^="_new"]').click(function() {
    return openWindow(this.href);
}


function openWindow(url) {

    if (window.innerWidth <= 640) {
        // if width is smaller then 640px, create a temporary a elm that will open the link in new tab
        var a = document.createElement('a');
        a.setAttribute("href", url);
        a.setAttribute("target", "_blank");

        var dispatch = document.createEvent("HTMLEvents");
        dispatch.initEvent("click", true, true);

        a.dispatchEvent(dispatch);
    }
    else {
        var width = window.innerWidth * 0.66 ;
        // define the height in
        var height = width * window.innerHeight / window.innerWidth ;
        // Ratio the hight to the width as the user screen ratio
        window.open(url , 'newwindow', 'width=' + width + ', height=' + height + ', top=' + ((window.innerHeight - height) / 2) + ', left=' + ((window.innerWidth - width) / 2));
    }
    return false;
}
</STYLE>