CF_Authorize_Net_3

This custom tag is a simple interface to the Authorize.Net (www.authorizenet.com) Gateway v3.0 and is designed to integrate electronic payments with your ecommerce applications.

The author makes no warranties, either express or implied, with respect to the use of this software.  use at your own risk.

Copyright 2000 Frank E. Banks

SYNTAX

[ ] indicates optional parameter
	
<cf_authorize_net_3
	amount="currency"
	card_num="credit_card_number"
	exp_date="credit_card_expiration_date"
	login="merchant_login"
	type="AUTH_CAPTURE/AUTH_ONLY/CAPTURE_ONLY/CREDIT/VOID/PRIOR_AUTH_CAPTURE"
	variable="structure_name"
	[password="merchant_password"]
	[delim_character="delimiter"]
	[address="cardholder_address"]
	[auth_code="authorization_code"]
	[avs_filter="tbd"]
	[aba_code="aba_code"]
	[acct_num="bank_account_number"]
	[acct_type="CHECKING/SAVINGS"]
	[bank_name="bank_name"]
	[city="cardholder_city"]
	[company="cardholder_company"]
	[country="cardholder_country"]
	[description="transaction_description"]
	[email="cardholder_email_address"]
	[email_customer="TRUE/FALSE"]
	[fax="cardholder_fax"]
	[invoice="invoice_number"]
	[first_name="cardholder_first_name"]
	[last_name="cardholder_last_name"]
	[method="CC(default)/ECHECK"]
	[phone="cardholder_phone"]
	[state="cardholder_state"]
	[test_request="TRUE/FALSE(default)"]
	[trans_id="transaction_ID"]>
	
NOTES:

While the AuthorizeNet documentation indicates that a merchant password is only required for transaction types "CREDIT", "VOID", "CAPTURE_ONLY", and "PRIOR_AUTH_CAPTURE" actual usage has proved that a merchant password is required for "AUTH_ONLY" and "AUTH_CAPTURE" transactions as well.  However, the password attribute is still optional when using this tag.
	
USAGE

This tag returns a structure object named the value of the VARIABLE attribute which contains the results of the request.  This structure includes the following keys:

struct_name.response_code = |1 = approved, 2 = declined, 3 = error|
struct_name.response_subcode
struct_name.response_reason_code
struct_name.response_reason_text
struct_name.response_auth_code
struct_name.response_avs_code
struct_name.response_trans_id

EXAMPLE

<cf_authorize_net_3 
	login="myMerchantLogin"
	amount="55.00"
	card_num="411111111111111"
	exp_date="0500"
	password="myMerchantPassword"
	type="AUTH_CAPTURE"
	variable="req">
	
<cfif req.response_code eq 1>

	Congratulations!
	
<cfelseif req.response_code eq 2>

	Sorry, your card was declined because of <cfoutput>#req.response_reason_text#</cfoutput>
	
<cfelse>

	An error occured when processing your credit card.  Error: <cfoutput>#req.response_reason_text#</cfoutput>
	
</cfif>
