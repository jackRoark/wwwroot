<!--- ==========================================================================

Template:           notPublic.inc
Author:             Tony Bilbao (tony@tonybilbao.com)
Site:               buyHardwareSupplies.com
Date:               8/21/2005

Description:        keep users out of admin pages

Notes:              Tony 12/05/14 3:53P Friday
                    commented everything out for now-->moved it to the bottom
                    for old time's sake
 
=========================================================================== --->
<CFIF   CGI.REMOTE_ADDR NEQ application.myCurrentIP_opera
    AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_att
    AND CGI.REMOTE_ADDR NEQ application.myCurrentIP_comcast
    AND CGI.REMOTE_ADDR NEQ application.mamsIP
    AND CGI.REMOTE_ADDR NEQ application.opasIPatt
    AND CGI.REMOTE_ADDR NEQ application.opasIPcomcast
    AND CGI.REMOTE_ADDR NEQ application.vm
    AND CGI.REMOTE_ADDR NEQ "50.140.100.251"<!--- opa 11:25 AM 4/4/2013 --->
    AND CGI.REMOTE_ADDR NEQ "71.196.15.51"<!--- opa Tony 1/29/15 11:33A --->
    AND CGI.REMOTE_ADDR NEQ "50.143.24.107"<!--- pap 12/12/14 5:37A Friday --->
    AND CGI.REMOTE_ADDR NEQ "50.206.204.8"<!--- boston park plaza 1/16/15 --->
    AND CGI.REMOTE_ADDR NEQ "162.255.137.98"<!--- t06@netrouting 2/04/15 6:51P Wednesday --->
    AND CGI.REMOTE_ADDR NEQ "24.60.1.237"<!--- 59 avon st --->
    AND CGI.REMOTE_ADDR NEQ "0:0:0:0:0:0:0:1"<!--- vm --->
    AND CGI.REMOTE_ADDR NEQ "207.244.170.44"<!--- alex sunny isles --->
    AND CGI.REMOTE_ADDR NEQ "52.201.222.153"<!--- ec2B --->
    AND CGI.REMOTE_ADDR NEQ "104.48.216.232"<!--- opa 5/03/19 4:28A Friday --->
    AND CGI.REMOTE_ADDR NEQ "34.230.25.50"<!--- ec2a 10/06/19 1:01A Sunday --->
    AND CGI.REMOTE_ADDR NEQ "18.212.84.157"<!--- ec2c 10/06/19 3:02P Sunday --->
    AND CGI.REMOTE_ADDR NEQ "3.81.221.252"<!--- ec2D1 5/31/20 7:15A Sunday --->
    AND CGI.REMOTE_ADDR NEQ "107.194.9.45"<!--- opa att 4/14/22 6:10A Thursday --->
    AND CGI.REMOTE_ADDR NEQ "70.255.103.193"<!--- opa att fiber 7/28/22 6:19A Thursday (still:251121)--->
    AND CGI.REMOTE_ADDR NEQ "104.191.248.143"<!--- 1/11/23 10:36A Wednesday, 5190 --->
    AND CGI.REMOTE_ADDR NEQ "162.236.165.103"<!--- 10/23/25 5:20A Thursday, 5190 --->
    AND CGI.REMOTE_ADDR NEQ "107.200.155.139"<!--- 10/23/25 5:20A Thursday, 5190 --->
    > <!---
    <CFMAIL
        TO="6179708111@tmomail.net"
        FROM="BuyHardwareSupplies.com<tbilbao@buyHardwareSupplies.com>"
        BCC="tbilbao@buyHardwareSupplies.com"
        subject="#CGI.REMOTE_ADDR# is tryna access notPublic.inc"><!--- doens't work
        #GetCurrentTemplatePath()# --->
        http://ip2location.com/#CGI.REMOTE_ADDR#
    </CFMAIL>
    <CFLOCATION URL="http://www.buyhardwaresupplies.com?notPublic_#CGI.REMOTE_ADDR#" ADDTOKEN="No"> --->
    <CFLOCATION URL="/notPublic.cfm?ip=#CGI.REMOTE_ADDR#" ADDTOKEN="No">

</CFIF>

<!---D1---> <!---
    <CFIF CGI.REMOTE_ADDR NEQ application.IP_2528massAve
        AND CGI.REMOTE_ADDR NEQ application.mamsIP
        AND LEFT(CGI.REMOTE_ADDR,7) NEQ "76.109."  <!--- mam new zoom modem --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.13"  <!--- dellserver1 --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.14" <!--- fall00 --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.15" <!--- memorial04 --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.16" <!--- fernanda --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.17" <!--- spring07b, rosa --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.18" <!--- thanksgiving06 --->
        AND CGI.REMOTE_ADDR NEQ "74.94.178.78" <!--- thanksgiving06 ---> <!---
        AND CGI.REMOTE_ADDR NEQ "71.194.27.211"
        AND CGI.REMOTE_ADDR NEQ "76.109.207.145"
        AND CGI.REMOTE_ADDR NEQ "24.62.4.145" ---><!---
        AND CGI.REMOTE_ADDR NEQ "10.1.10.20" fall08 --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.63" <!--- fall08 --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.19"<!--- spring07a --->


        <!--- duff home --->
        AND CGI.REMOTE_ADDR NEQ "146.115.27.14"

        <!---
        AND CGI.REMOTE_ADDR NEQ "75.149.136.97"
        AND CGI.REMOTE_ADDR NEQ "75.149.136.201" --->
        AND CGI.REMOTE_ADDR NEQ "98.211.170.50" <!--- opa --->
        AND CGI.REMOTE_ADDR NEQ "67.191.63.142" <!--- opa --->
        AND CGI.REMOTE_ADDR NEQ "98.254.229.16" <!--- opa 1/10/2010 --->
        AND CGI.REMOTE_ADDR NEQ "98.254.234.32" <!--- opa 5/16/2011 (after blackout) --->
        AND CGI.REMOTE_ADDR NEQ "71.229.98.160" <!--- opa 6/2/2011 --->
        AND CGI.REMOTE_ADDR NEQ "71.196.8.118" <!--- opa 12/6/2011 --->
        AND CGI.REMOTE_ADDR NEQ "66.229.63.234" <!--- opa 8/28/2012 (after issac) --->
        AND CGI.REMOTE_ADDR NEQ "50.138.9.64" <!--- opa 12:23 PM 1/2/2012 (after comcast was down for 2 hours);also 2:36 PM 6/6/2012 --->
        AND CGI.REMOTE_ADDR NEQ "74.75.60.13"<!--- duff in maine --->
        AND CGI.REMOTE_ADDR NEQ "72.224.202.184"
        AND CGI.REMOTE_ADDR NEQ "76.178.241.14"<!--- duff after linksys --->

        AND CGI.REMOTE_ADDR NEQ "173.12.107.158"<!--- gateway --->
        AND CGI.REMOTE_ADDR NEQ "173.12.107.154"<!--- bhs --->
        AND CGI.REMOTE_ADDR NEQ "173.12.107.155"<!--- rpc --->

        AND CGI.REMOTE_ADDR NEQ "10.1.10.162"<!--- garage --->
        AND CGI.REMOTE_ADDR NEQ "10.1.10.34"
        AND CGI.REMOTE_ADDR NEQ "10.1.10.10"

        AND CGI.REMOTE_ADDR NEQ "98.203.64.6"<!--- condo w/wireless router--->
        AND CGI.REMOTE_ADDR NEQ "98.203.59.105"<!--- condo w/wireless router --->
        AND CGI.REMOTE_ADDR NEQ "71.196.106.76"<!--- condo w/router --->
        AND CGI.REMOTE_ADDR NEQ "76.26.11.153"<!--- condo w/router --->
        AND CGI.REMOTE_ADDR NEQ "174.48.144.52"<!--- condo linksys then vonage --->
        AND CGI.REMOTE_ADDR NEQ "76.26.10.169"<!--- condo linksys --->

        AND CGI.REMOTE_ADDR NEQ "65.10.142.13"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "65.10.153.190"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "72.153.240.17"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "72.153.60.132"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "65.10.164.155"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "65.3.238.66"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "62.219.112.154"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "65.10.167.235"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "65.10.167.134"<!--- 601 burlington --->
        AND CGI.REMOTE_ADDR NEQ "70.156.180.148"<!--- 601 burlington --->

        AND CGI.REMOTE_ADDR NEQ "76.108.2.31"<!--- opa new --->
        AND CGI.REMOTE_ADDR NEQ "155.52.208.80"<!--- MGH --->
        AND CGI.REMOTE_ADDR NEQ "67.186.135.96"<!--- 328a highland --->
        AND CGI.REMOTE_ADDR NEQ "208.71.36.71"<!--- park plaza --->
        AND CGI.REMOTE_ADDR NEQ "66.229.68.36"<!--- alex --->
        AND CGI.REMOTE_ADDR NEQ "50.138.88.194"<!--- condo 12:21 PM 5/24/2012 --->
        AND CGI.REMOTE_ADDR NEQ "98.203.56.131"<!--- condo 11:57 AM 6/7/2012 --->
        AND CGI.REMOTE_ADDR NEQ "174.48.148.51"<!--- condo 11:50 AM 7/12/2012 --->
        AND CGI.REMOTE_ADDR NEQ "174.48.146.100"<!--- condo 11:59 AM 8/13/2012 --->
        AND CGI.REMOTE_ADDR NEQ "71.57.132.214"<!--- condo 11:59 AM 10:53 AM 4/3/2013 --->
        AND CGI.REMOTE_ADDR NEQ "98.203.108.230"<!--- condo after new router 11:59 AM 7/16/2013 --->
        AND CGI.REMOTE_ADDR NEQ "174.48.149.48"<!--- hollyhood 3:10 PM 10/12/2013 --->
        AND CGI.REMOTE_ADDR NEQ "127.0.0.1"<!--- adams st. 8:52 PM 7/12/2014 --->
        AND CGI.REMOTE_ADDR NEQ "50.128.224.234"<!--- mam new modem 10:54 AM 7/25/2014  --->
        AND CGI.REMOTE_ADDR NEQ "50.140.100.251"<!--- opa 11:25 AM 4/4/2013 - 10:53 AM 7/25/2014 so far --->
               --->