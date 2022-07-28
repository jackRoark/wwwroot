var RE_EXP_PATTERN_EMAIL = "^[A-Za-z0-9\\-_]{1,}(\\.[A-Za-z0-9\\-]{1,})*@[A-Za-z0-9\\-_]{1,}(\\.[A-Za-z0-9\\-]{1,})*$";
    function validateGeneric(pattern, str){
        var regExp
        regExp = new RegExp(pattern);
        return regExp.test(str);
    }
    function validateEmail(str){
        return validateGeneric(RE_EXP_PATTERN_EMAIL, str);
    }
    function validateAndSubmit(){
        if (document.form_contactUs.textArea_questionsComments.value == ""){
            alert("Please enter your comment or question.");
            return false;
        }else if(document.form_contactUs.text_email.value == ""){
            alert("Please enter your email address.");                 
            return false;     
        }else if(!validateEmail(document.form_contactUs.text_email.value)){
            alert("Please verify your email address.");
            return false;
        }else{
            document.form_contactUs.button_sendNow.disabled = true;    
            document.form_contactUs.button_sendNow.value = "Please wait...";
        }
    }