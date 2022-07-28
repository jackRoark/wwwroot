<cfSCRIPT>
    // from https://cflib.org/udf/UPCCheckDigit
    gtin14 = "10046224933981";
    gtin11 = mid(gtin14, 3, 11);
    odd = 0;
    even = 0;
    total = 0;

    if (NOT IsNumeric(gtin11) OR Len(gtin11) NEQ 11)
        return(-1);

    for (i=1; i LT 12; i=i+1){
            if (i MOD 2)
                odd=odd+Mid(gtin11, i, 1);
            else
                even=even+Mid(gtin11, i, 1);
        }

    total=(odd*3)+even;
    total=total mod 10;

    if (total eq 0)
        checkDigit = 0;
    else
        checkDigit = 10-total;
    

    gtin12 = gtin11 & checkDigit;
            URL.u = gtin12;
</cfSCRIPT>

<CFOUTPUT>#URL.u#</CFOUTPUT>