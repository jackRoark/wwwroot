
function moveButton(elem){
    thisID = $(elem).parent().attr("id");
    thisID2= thisID.substring(0,5);
    alert($(elem).parent().attr("class"));
    if( $(elem).parent().attr("class") == "class_acenet" ){
        $(elem).appendTo('.class_bhs');
    }else{
        $(elem).detach().appendTo('#nonSelected'); 
    }
}

     //replace default with a bhs image
     $(document).ready(function() {
        $(".class_bhs").click(function () {
            alert("id: " + this.id + " class: " + this.class);
           //alert($(this).class(););
            // thisDefaultDiv =
          //  $(this).clone().appendTo("#id_div_default");
            $("#id_div_default").replaceWith(this);


        });
     });
     //delete something
     $(document).ready(function() {
        $("IMG").dblclick(function () {
            alert('dbl');
            $("IMG").detach();
        });
     });

function moveButton(elem){
    thisID = $(elem).attr("id");
    //endOfString = Len()
    alert(thisID)
    thisID2= thisID.substring(12,7432);//quick dirty end of string
    alert(thisID2);

    //if img on acenet, move to bhs
    if( $(elem).attr("class") == "class_acenet" ){
        $(elem).clone().appendTo('.class_bhs');
        alert('if');
    //otherwise delete it
    }else{
        $(elem).detach(); 
        alert('else');
    }
}


$(document).ready(function() {
   $("#id_button_offOn").click(function () {
       alert();
      $("#id_iframe_admin20").hide();

   });
});