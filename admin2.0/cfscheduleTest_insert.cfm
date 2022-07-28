

<CFQUERY NAME="none" DATASOURCE="#application.bhsOrderInfo1#">
    INSERT INTO tb_scratch(
        country,
        dt_now,
        Birth_Date
        )
    VALUES (
        'sceduled 5.5 min after',
        #Now()#,
         #CreateODBCDateTime(Now())#
        )
</CFQUERY>
