/*<%--============================================================================

Template:           javascript_decimalFormater.inc
Author:             Arcadiy Ivanov (arcadiy.ivanov@corp.optimalgain.com)
Site:               optimalgain.com
Date:               11/20/01

Description:        

JSP:                none

Functionality:      

Notes:              (N, DecPlaces, PadZeroes)
                    
                    N is the number to be formatted
                    
                    DecPlaces is the number of decimal places desired
                    
                    PadZeroes is either 0 or 1 to instruct whether or not to pad
                    with zeroes
                    
                    function padZeroes(N, DecPlaces) is used within the
                    function decimalFormat(N, DecPlaces, PadZeroes) and not to be
                    used on its own.
                    
                    
                    
============================================================================--%>
<SCRIPT Language="JavaScript1.2">
*/
function decimalFormat(N, DecPlaces, PadZeroes, PutCommas)
{
    var dNumber, szNumber, iDecPlaces, iFPointPos, iDigCount;
    if(DecPlaces == null)
    {
        var DecPlaces = 2;
    }
    if(PadZeroes == null)
    {
        var PadZeroes = true;
    }
    if(PutCommas == null)
    {
        var PutCommas = false;
    }
    iDecPlaces = parseInt(DecPlaces);
    dNumber = parseFloat(N);
    bPadZeroes = new Boolean(PadZeroes);
    if(isNaN(iDecPlaces))
        return "";
    if(iDecPlaces < 0)
        return (bPadZeroes ? padZeroes(0, iDecPlaces) : "0");
    if(isNaN(dNumber))
        return (bPadZeroes ? padZeroes(0, iDecPlaces) : "0");
    szNumber = dNumber.toString();
    iFPoint = szNumber.indexOf(".", 0);
    iDigCount = szNumber.length - iFPoint - 1;
    if(iFPoint != -1)
    {
        iFPoint ++;
        if(iDigCount > iDecPlaces)
        {
            if(iDecPlaces > 0)
                szNumber = szNumber.substring(0, iFPoint + DecPlaces);
            else
                szNumber = szNumber.substring(0, iFPoint - 1);
        }
        else
            if(bPadZeroes)
            {
                for(i = 0; i < DecPlaces - iDigCount; i++)
                    szNumber += "0";
            }
    }
    else
    {
        if(bPadZeroes)
        {
            szNumber = padZeroes(dNumber, iDecPlaces);
        }
    }
    if(PutCommas && szNumber.indexOf(',') == -1)
    {
        var FPPos, i;
        FPPos = (szNumber.indexOf(".") == -1 ? szNumber.length - 1 : szNumber.indexOf(".") - 1) - 2;
        for(i = FPPos; i >= 0; i -= 3)
        {
            if(i != 0)
                szNumber = szNumber.substr(0, i) + "," + szNumber.substr(i, szNumber.length);
        }
    }
    return szNumber;
}

function parseFloatEx(str)
{
    var i, c, fppos, re;
    if(str == null || str == "")
        return 0;
    if(str.indexOf(',,') != -1)
        return NaN;
    while(str.indexOf(',') != -1)
        str = str.replace(',', '');
    fppos = (str.indexOf(".") == -1 ? (str.length - 1) : str.indexOf(".")) - 3;
    for(i = str.length - 1; i >= 0; i--)
    {
        c = str.charAt(i);
        if(i != 0 && c == '-')
        {
            return NaN;
        }
       /* else if(i == (str.length - 1) && c == '.')
        {
            return NaN;
        }*/
        else if(c != '.' && c != ',' && c != '-' && isNaN(parseInt(c)))
        {
            return NaN;
        }
    }
    return parseFloat(str);
}

function padZeroes(N, DecPlaces)
{
    var i, szStr;
    szStr = "" + N.toString() + (DecPlaces > 0 ? "." : "");
    for(i = 0; i < DecPlaces; i++)
        szStr += "0";
    return szStr;
}
/*
</SCRIPT>*/