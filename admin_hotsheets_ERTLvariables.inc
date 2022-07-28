<!--- ==========================================================================

Template:           admin_hotsheets_ERTLvariables.inc 
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/12/2009  

Description:        the hotsheet variables gotten in the loops of 
                    admin_hotsheetsResults.cfm and admin_hotsheetsDisplay.cfm 

Notes:              from admin_hotsheets_EHTSvariables.inc
                        
=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSCRIPT>
    RecordID                = Mid(currentLine,1,4);                     //01
    StoreNumber             = Mid(currentLine,5,5);                     //02
    ERTLRequestFlag         = Mid(currentLine,10,1);                    //03
    AceStockNumber          = Mid(currentLine,11,8);                    //04
    AceRetailAmount         = Mid(currentLine,19,7);                    //05
    
    AceRetailChangeFlag     = Mid(currentLine,26,1);                   //06
    Level1RetailAmount      = Mid(currentLine,27,7);               //07
    Level1RetailChangeFlag  = Mid(currentLine,34,1);              //08    
    Level2RetailAmount      = Mid(currentLine,35,7);              //09 
    Level2RetailChangeFlag  = Mid(currentLine,42,1);                    //10 
    
    MRURetailPrice          = Mid(currentLine,43,7);                   //11 
    MRURetailChangeFlag     = Mid(currentLine,50,1);                    //12
    RetailLevelDeptCode     = Mid(currentLine,51,1);                    //13 
    StockItemDept           = Mid(currentLine,52,1); // / 1;                //14 
    MSURetailUnits          = Mid(currentLine,53,5);                   //15 
    
    BrandName               = Mid(currentLine,58,20);                   //16 
    Brandnamechangeflag     = Mid(currentLine,78,1);                   //17
    ConsumerUnitQuantity    = Mid(currentLine,79,8);                   //18 
    ConsumerUnittext        = Mid(currentLine,87,3);                   //19 
    Consumerunitchangeflag  = Mid(currentLine,90,1);                   //20 
    
    //for inserting/updating
    AceRetailAmount         = AceRetailAmount       /100;
    Level1RetailAmount      = Level1RetailAmount    /100;
    Level2RetailAmount      = Level2RetailAmount    /100;
    MSURetailUnits          = MSURetailUnits        /1;
    ConsumerUnitQuantity    = ConsumerUnitQuantity  /1000;
    
    /*
    .)
    costNoHC                = OMcostNoHC / OMrsc;
    costNoHC_trimmed        = Left(costNoHC,"10");
    level2_trimmed          = Left(retailRegularMatrix,"8");
    weightOrCubic_corrected = NumberFormat(weightOrCubic / 10 * OMrsc,"9999.9");
    if(weightOrCubic_corrected EQ 0){
        weightOrCubic_corrected = 0.1;
    }
    
    OMcostYesHC = OMcostNoHC + OMcostNoHC * .10;
    costYesHC = OMcostYesHC / OMrsc;
    OMaceRetail = retailAce * OMrsc;
    OMtailoredRetail = retailTailored * OMrsc;
    */
            
</CFSCRIPT>