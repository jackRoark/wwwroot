<!--- ==========================================================================

Template:           admin_hotsheets_EHTSvariables.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               9/20/2005

Description:        the hotsheet variables gotten in the loops of
                    admin_hotsheetsResults.cfm and admin_hotsheetsDisplay.cfm

Notes:

=========================================================================== --->
<CFINCLUDE TEMPLATE="notPublic.inc">

<CFSCRIPT>
    //page 18 ----------------------------------------------------------
    recordID                = Mid(currentLine,1,4);                     //01
    storeNumber             = Mid(currentLine,5,5);                     //02
    changeCentralWareHouse  = Mid(currentLine,10,1);                    //03
    aceNumber               = Mid(currentLine,11,8);                    //04
    if(aceNumber IS "REF0990 "){
        aceNumber = 0;
    }
    commGroup               = Mid(currentLine,19,2);                    //05
    description             = Mid(currentLine,21,24);                   //06
    OMcostNoHC              = Mid(currentLine,45,7) / 100;              //07
    retailRegularMatrix     = Mid(currentLine,52,7) / 100;              //08    LEVEL 2

    retailAce               = Mid(currentLine,59,7) / 100;              //09
    unitsRetail             = Mid(currentLine,66,5);                    //10
    mfgNum                  = Mid(currentLine,71,15);                   //11
    vendorNum               = Mid(currentLine,86,5);                    //12
    warehousePageSuffix     = Mid(currentLine,91,6);                    //13
    OMrsc                   = Mid(currentLine,97,5) / 1;                //14
    OMtext                  = Mid(currentLine,102,7);                   //15
    Sblind                  = Mid(currentLine,109,1);                   //16

    //page 19 ----------------------------------------------------------
    merchClass              = Mid(currentLine,110,3);                   //17
    priceStrategyCode       = Mid(currentLine,113,2);                   //18
    shelfSequence           = Mid(currentLine,115,5);                   //19
    exceptionMargin         = Mid(currentLine,120,3);                   //20
    weightOrCubic           = Mid(currentLine,123,5);                   //21

    retailTailored          = Mid(currentLine,128,7) / 100;             //22
    pricingModeCode         = Mid(currentLine,135,1);                   //23
    actualMargin            = Mid(currentLine,136,5) / 100;             //24
    mCode                   = Mid(currentLine,141,1);                   //25

    //page 20 ----------------------------------------------------------
    changeCode              = Mid(currentLine,142,1);                   //26
    bulletinCode            = Mid(currentLine,143,1);                   //27
    changeFlag1             = Mid(currentLine,144,1);                   //28
    changeFlag2             = Mid(currentLine,145,1);                   //29
    changeFlag3             = Mid(currentLine,146,1);                   //30
    changeFlag4             = Mid(currentLine,147,1);                   //31

    //page 21 ----------------------------------------------------------
    changeFlag5             = Mid(currentLine,148,1);                   //32
    changeFlag6             = Mid(currentLine,149,1);                   //33
    changeFlag7             = Mid(currentLine,150,1);                   //34
    changeFlag8             = Mid(currentLine,151,1);                   //35
    changeFlag9             = Mid(currentLine,152,1);                   //36

    changeFlag10                = Mid(currentLine,153,1);               //37
    replacementStockNumber      = Mid(currentLine,154,8);               //38
    descriptionChangeFlag       = Mid(currentLine,162,1);               //39
    handlingChargeChangeFlag    = Mid(currentLine,163,1);               //40
    defectiveGoodsChangeFlag    = Mid(currentLine,164,1);               //41

    //page 22 ----------------------------------------------------------
    defectiveGoodsCode              = Mid(currentLine,165,2);           //42
    EHTSrequestCode                 = Mid(currentLine,167,1);           //43
    variableHandlingCharge          = Mid(currentLine,168,4);           //44
    variableHandlingChargeFlag      = Mid(currentLine,172,1);           //45
    pluggedRetail                   = Mid(currentLine,173,1);           //46

    changeFlagPriceStrategyCode     = Mid(currentLine,174,1);           //47
    changeFlagProductDefinitionCode = Mid(currentLine,175,1);           //48
    productGroupCode                = Mid(currentLine,176,2);           //49
    productDefinitionCode           = Mid(currentLine,178,1);           //50
    centralWarehouseCode            = Mid(currentLine,179,1);           //51

    //page 23 ----------------------------------------------------------
    releaseOfSoftware               = Mid(currentLine,180,1);           //52

    //for inserting/updating
    //THEY CHANGED 45 - 51 "Dealer cost per order multiple without handling charge."
    //AT AROUND THE TIME SAP TOOK OVER!
    OMcostNoHC_actual       = OMcostNoHC / 1.1;
    //Tony 5/20/15 1:08P Wednesday: some OMrsc are 0; see HSD_150520_105812_file0002.mbx
    /*if(OMrsc IS 0){
        OMrsc = 7432;
    }--let it break again if it happens again*/
    costNoHC                = OMcostNoHC_actual / OMrsc;
    costNoHC_trimmed        = Left(costNoHC,"10");

    //depracated
    //level2_trimmed          = Left(retailRegularMatrix,"8");

    weightOrCubic_corrected = NumberFormat(weightOrCubic / 10 * OMrsc,"9999.9");
    if(weightOrCubic_corrected LT 0.1){
        weightOrCubic_corrected = 0.1;
    }
    //for when whole pallet weight is listed
    //IF(Len(weightOrCubic_corrected GT 6)){
    IF(weightOrCubic_corrected GT 9999.9){
        weightOrCubic_corrected = 9999.9;
    }

    //for display
    //OMcostYesHC = OMcostNoHC + OMcostNoHC * .10;
    OMcostYesHC = OMcostNoHC;
    costYesHC = OMcostYesHC / OMrsc;
    OMaceRetail = retailAce * OMrsc;
    OMtailoredRetail = retailTailored * OMrsc;

</CFSCRIPT>