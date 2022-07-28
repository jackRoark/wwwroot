:: ROBOCOPY Source_folder Destination_folder [files_to_copy] [options]
:: /XO : eXclude Older - if destination file exists and is the same date
:: /MAXAGE:n : MAXimum file AGE - exclude files older than n days/date.

:: used mainly for api_*.cfm that are bandwidth-heavy that I want to run on ec2C:
::     \rakAPIs\api_*.cfm
:: and 
::     \scrapes\uom_CaseQuantity_ProductOverview_Description.vbs
::         uom_vbs__fix.bat
::         uom_vbs__comingFrom_scrapeSecond.bat
::         uom_vbs__comingFrom_step2.bat
::         etc
::     
:: ??: extra file in \rakAPIs\: dropCreate_tb_liveImages.cfm
:: (not in \\vm-win10pro\wwwroot\rakuten2.0) I guess from when I 
:: 
:: was thinking of running it there, but it's run on vm with 
:: http://52.226.68.22/admin2.0/ 


ROBOCOPY ^
 "\\25.18.124.16\ColdFusion\cfusion\wwwroot\rakuten2.0" ^
 C:\ColdFusion2018\cfusion\wwwroot\rakAPIs ^
 *.cfm *.sql ^
 /XO ^
 /MAXAGE:1

ROBOCOPY ^
 \\25.18.124.16\z\scrapes ^
 C:\Z\scrapes *.vbs *.bat ^
 /XO ^
 /MAXAGE:1

rem pause