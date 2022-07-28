test_jqueryBlur.html

<SCRIPT src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></SCRIPT>
<form>
  <input id="id_opaRetail" type="text"   value="Field1">
  <input id="id_min"       type="text"   value="Field2">
  <input id="id_hidden_pk" type="hidden" value="7432">
</form>
<div id="other">
  Trigger the handler
</div>
The event handler can be bound to the first input field:
<SCRIPT>
    $( "#id_opaRetail" ).focus(function() {
        $("#id_opaRetail").css({"border":"1px solid red", "background-color":"yellow"});
        $("#id_min").css({"border":"1px solid red", "background-color":"yellow"});
    });
    $( "#id_min" ).blur(function() {
        var thisOpaRetail = $("#id_opaRetail").val();
        var thisMin       = $("#id_min").val();
        var thisPk        = $("#id_hidden_pk").val();
        $("#stage").load('admin_WOF_ajax_insertUpdate.cfm', {
            "json_opaRetail":thisOpaRetail,
            "json_min":thisMin,
            "json_pk":thisPk
        } );
        //alert(  thisOpaRetail + thisMin  );
        $("#id_opaRetail").css({"border":"1px solid green", "background-color":"white"});
        $("#id_min").css({"border":"1px solid green", "background-color":"white"});
    });
</SCRIPT>

<DIV ID="stage" style="border:1px solid black">qwer</DIV>