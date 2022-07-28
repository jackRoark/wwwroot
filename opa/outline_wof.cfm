

<!--- first see if it's already in WOF --->
if not in wof
    <!--- checkFirst tb_detail4 rsc-F--->
    if yes rsc-F
        get all
        details
        from  tb_detial4
    if no rsc-F
        <!--- if not in tb_detail4 rsc-F, check tb_detail4 rsc-X--->
        if yes rsc-X
            get all
            details
            from  tb_detial4
        if no rsc-X
            <!--- if not in neither rsc --->
if yes in wof
    update QOH
end if



