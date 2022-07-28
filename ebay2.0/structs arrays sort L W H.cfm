<!---  <CFSCRIPT>
       myStruct={"DC_ITEMDIMENSIONSL":2.3,"DC_ITEMDIMENSIONSW":3.5,"DC_ITEMDIMENSIONSH":4.5};

       myNewSort=myStruct.sort("numeric","asc");
       WriteDump(myNewSort);
       WriteDump(myNewSort[1]);
       WriteDump(myNewSort[2]);
       asdf = myNewSort[2];
       WriteDump("myStruct.#asdf#");
    qwer = "myStruct.#asdf#";
zxvc=evaluate("qwer");
       thisLetter = "#myNewSort[3]#";
       WriteDump("<BR>this letter: " & thisLetter);
       thisNumber = 3;
       //WriteDump(myStruct.eval(#thisLetter#));
       WriteDump(myStruct#thisNumber#);

       
</CFSCRIPT>
<CFDUMP VAR="#zxvc#" EXPAND="yes"><CFEXIT><CFEXIT><!--- 

<CFDUMP VAR="#myStruct#" EXPAND="yes" label="myStruct"><CFEXIT>
<CFDUMP VAR="#myNewSort[1]#" EXPAND="yes"><CFEXIT>
<CFDUMP VAR="#myNewSort[1]#" EXPAND="yes"><CFEXIT> ---> --->
<hr>
<CFQUERY NAME="q_dims" DATASOURCE="#application.bhs_inventory1#">
    SELECT dc_ItemDimensionsL, dc_ItemDimensionsW, dc_ItemDimensionsH, si_omsPerTHIScase
    FROM tb_forEbay20
    WHERE vc_sku = '6109037'
</CFQUERY>
 <CFSCRIPT>
    // build struct with returned values
    struct_dims_original = {
        "DC_ITEMDIMENSIONSL": q_dims.DC_ITEMDIMENSIONSL,
        "DC_ITEMDIMENSIONSW": q_dims.DC_ITEMDIMENSIONSW,
        "DC_ITEMDIMENSIONSH": q_dims.DC_ITEMDIMENSIONSH
    };
    writeDump(struct_dims_original);

    // sort struct by value, return the names (iow, return names by order of their values)
    struct_dims_sorted = StructSort(struct_dims_original, "numeric","asc");

    // these are the names
    theFirstName  = struct_dims_sorted[1];
    theSecondName = struct_dims_sorted[2];
    theThirdName  = struct_dims_sorted[3];

    // these are the values
    theFirstValue  = struct_dims_original.find(struct_dims_sorted[1]);
    theSecondValue = struct_dims_original.find(struct_dims_sorted[2]);
    theThirdValue  = struct_dims_original.find(struct_dims_sorted[3]);
    theThirdValueB = structFind(struct_dims_original, struct_dims_sorted[1]);

                    // asfd = struct_dims_original.find("DC_ITEMDIMENSIONSL");
                    // qwer = struct_dims_original.find(struct_dims_sorted[1]);
                    // theSecondName = "#struct_dims_sorted[2]#";
                    // theThridName  = "#struct_dims_sorted[3]#";

    // now assign each it's new value -->no, not like this. this just assigns it to a new variable named
    #theFirstName#  = theFirstValue + 1000;
    // theSecondName = theFirstValue + 2000;
    // theThirdName  = theFirstValue + 3000;

// correct:
    // struct_dims_sorted[1] = theFirstValue  + 1000;
    // struct_dims_sorted[2] = theSecondValue + 2000;
    // struct_dims_sorted[3] = theThirdValue  + 3000;


     //  StructUpdate(struct_dims_original,struct_dims_sorted[1],6);
       // StructUpdate(myStruct,"e",6);
    // struct_dims_original.update(struct_dims_sorted[1],theFirstValue+10000);

    // writeDump(struct_dims_original);
    // writeDump(struct_dims_sorted[1]);
    // writeDump(struct_dims_sorted[2]);
    // writeDump(struct_dims_sorted[3]);

      // // theFirstValue  = struct_dims_original#theFirstName#;
      // WriteDump(asfd);
      // WriteDump(qwer);
      // WriteDump(struct_dims_original#theThridName#);
      // WriteDump(struct_dims_original#theSecondName#);
      // // theSecondValue = struct_dims_original#struct_dims_sorted[2]#;
      // // theThridValue  = struct_dims_original#struct_dims_sorted[3]#;

      // // StructUpdate(struct_dims_original, key, value)

// final:
struct_dims_sorted[1] = struct_dims_original.find(struct_dims_sorted[1]) * q_dims.si_omsPerTHIScase ^(1/2);
struct_dims_sorted[2] = struct_dims_original.find(struct_dims_sorted[2]) * q_dims.si_omsPerTHIScase ^(1/2);
struct_dims_sorted[3] = struct_dims_original.find(struct_dims_sorted[3]) * 1;

</CFSCRIPT>
<PRE>
<CFOUTPUT>
DC_ITEMDIMENSIONSL_new::: #theFirstName# = #theFirstValue# == #struct_dims_sorted[1]# (used to be #q_dims.DC_ITEMDIMENSIONSL#)                      
DC_ITEMDIMENSIONSW_new::: #theSecondName#= #theSecondValue#== #struct_dims_sorted[2]# (used to be #q_dims.DC_ITEMDIMENSIONSW#)                      
DC_ITEMDIMENSIONSH_new::: #theThirdName# = #theThirdValue# == #struct_dims_sorted[3]# (used to be #q_dims.DC_ITEMDIMENSIONSH#) 
#theThirdValueB#                       
</CFOUTPUT>==
<CFDUMP VAR="#struct_dims_original#" EXPAND="yes"><CFEXIT>


see google spreadsheet "temp spreadsheet"/"multiplying L W H by OM"
https://docs.google.com/spreadsheets/d/1A93BSURVDm8TwDjd3rYcyh06MrrdzYu_NVWHzGu8JQM/edit#gid=929918055