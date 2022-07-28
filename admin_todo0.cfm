<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN">
<html>
<head>
<title>Example</title>
<style>
OPTION.white {
	color: black;
	background-color: white;
}
OPTION.red {
	color: red;
	background-color: #DBDBDB;
}
OPTION.blue {
	color: blue;
	background-color: #DBDBDB;
}
OPTION.green {
	color: green;
	background-color: #FFFFCC;
}
</style>
<script language="JavaScript" src="sort.js"></script>
</head>

<body>

<form method="post" action="" onsubmit="selectall('order');">

<select name="order[]" size="16" multiple="multiple" id="order" onmousewheel="mousewheel(this);" ondblclick="selectnone(this);">
	<option value="13" id="a01" class="red">0Red 1</option>
	<option value="14" id="a02" class="white">1White 1</option>
	<option value="17" id="a03" class="red">2Red 2</option>
	<option value="15" id="a04" class="blue">3Blue 1</option>
	<option value="16" id="a05" class="red">4Red 3</option>
	<option value="25" id="a06" class="white">White 2</option>
	<option value="19" id="a07" class="red">Red 4</option>
	<option value="20" id="a08" class="blue">Blue 2</option>
	<option value="18" id="a09" class="green">Green 1</option>
	<option value="26" id="a10" class="green">Green 2</option>
	<option value="21" id="a11" class="red">Red 5</option>
	<option value="22" id="a12" class="red">Red 6</option>
	<option value="27" id="a13" class="red">Red 7</option>
	<option value="24" id="a14" class="red">Red 8</option>
	<option value="23" id="a15" class="blue">Blue 3</option>
</select>

</form>
<INPUT TYPE="submit">

<input type="button" value="Add" onclick="additem('order',prompt('Enter Text','New Element'),prompt('Enter Value',10),parseInt(prompt('Enter Index\n0 is first element',0),10),'','',prompt('Enter color','orange'),prompt('Enter background color','green'),confirm('Do you want the new added\nelement to be selected?'));" title="Add"><br><br>
<input type="button" value="Remove" onclick="removeitem('order',true);" title="Remove"><br><br>


<br><br>
<input type="button" value="Top" onclick="top('order');" title="Top"><br><br>
<input type="button" value="Up" onclick="up('order');" title="Up"><br><br>
<input type="button" value="Viceversa" onclick="viceversa('order');" title="Viceversa"><br><br>
<input type="button" value="Viceversa only selected" onclick="viceversa('order', true);" title="Viceversa only selected"><br><br>
<input type="button" value="Swap" onclick="swap('order');" title="Swap"><br><br>
<input type="button" value="Down" onclick="down('order');" title="Down"><br><br>
<input type="button" value="Bottom" onclick="bottom('order');" title="Bottom"><br><br><br><br>

<input type="button" value="Sort by text" onclick="listsort('order',0, false, true);" title="Sort by text"><br><br>
<input type="button" value="Sort by value" onclick="listsort('order',1);" title="Sort by value"><br><br>
<input type="button" value="Sort by color" onclick="listsort('order',2);" title="Sort by color"><br><br>
<input type="button" value="Sort by background" onclick="listsort('order',3);" title="Sort by background"><br><br>
<input type="button" value="Sort by class" onclick="listsort('order',4);" title="Sort by class"><br><br>
<input type="button" value="Sort by id" onclick="listsort('order',5);" title="Sort by id"><br><br>

</body>
</html>
