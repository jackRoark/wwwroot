/*see VSS, 4th version, for comments*/
function printThisPage(){
	if (window.print){
        window.print();
	}else{
		alert('(Your browser/operating system doesn\'t support this feature.\n\nTo print this page, select \'Print\' from the File menu. \n');
	}
}


