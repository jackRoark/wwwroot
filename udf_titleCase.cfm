<!--- ==========================================================================

Template:           udf_titleCase.cfm
Author:             Tony Bilbao (tony@tonybilbao.com) 
Site:               buyHardwareSupplies.com 
Date:               7/11/2004 

Description:        

Notes:              from
                    http://lab.artlung.com/other/coldfusion-titlecase/
                    
                    /*
                     * function - titleCase()
                     * accepts and returns string data
                     * this function is similar to LCase or UCase,
                     * http://livedocs.macromedia.com/coldfusion/6.1/htmldocs/functiob.htm
                     * http://livedocs.macromedia.com/coldfusion/6.1/htmldocs/funca112.htm
                     * it formats a string according to predefined rules.
                     * first it separates test so that it is formatted
                     * With All Words With Initial Capital Letters
                     * And With The Rest Of The Letters In Lowercase,
                     * then, it takes special cases and adjusts, for example,
                     * it changes some words, like Of and The to of and the,
                     * when they are not the first part of a string,
                     * also, it adjusts for names like McKenna.
                     * it was designed for the college database which was provided
                     * in ALLCAPS.
                     * questions? http://artlung.com/feedback/
                     * 2003/04/22
                    */  
                        
=========================================================================== --->
<cfscript>

function titleCase(string)  {
	if (len(string) gt 1)
	{
		string = lcase(string);

		if (refind("^[a-z]", string))  {
		string = ucase(left(string, 1)) & right(string,
(len(string) - 1 ));
		}

		next = refind("[[:space:][:punct:]][a-z]", string);

		while (next)  {
			if (next lt (len(string) - 1)) {
			string = left(string, (next)) & ucase(mid(string,next+1, 1)) &  right(string, (len(string) - (next + 1)));
			} else {
			string = left(string, (next)) & ucase(right(string, 1));
			}

		next = refind("[[:space:][:punct:]][a-z]", string, next);
		}
	} else {
	string = ucase(string);

	}
/* post fixes */
/* Recall that "Replace()" is case sensitive */
string = Replace(string," And "," & ","ALL");
string = Replace(string,'"Ge" ',' "GE" ','ALL');//(general electric (no space before it, since it's at the beginning)
string = Replace(string," Hp "," HP ", "ALL");//horsepower
string = Replace(string,"Dwv ","DWV ", "ALL");//horsepower

string = Replace(string," Of "," of ","ALL");
string = Replace(string,"'S ","'s ","ALL");
string = Replace(string," At "," at ","ALL");
string = Replace(string," The "," the ","ALL");
string = Replace(string," For "," for ","ALL");
string = Replace(string," De "," de ","ALL");
string = Replace(string," Y "," y ","ALL");
string = Replace(string," In "," in ","ALL");

/* roman numerals */
string = Replace(string," Iii"," III","ALL");
string = Replace(string," Ii"," II","ALL");

/* specific cases of acronyms */
string = Replace(string,"Abc ","ABC ","ALL");
string = Replace(string,"Abcd","ABCD ","ALL");
string = Replace(string,"Aaa ","AAA ","ALL");
string = Replace(string,"Cbe ","CBE ","ALL");
string = Replace(string,"Cei ","CEI ","ALL");
string = Replace(string,"Itt ","ITT ","ALL");
string = Replace(string,"Mbti ","MBTI ","ALL");
string = Replace(string,"Cuny ","CUNY ","ALL");
string = Replace(string,"Suny ","SUNY ","ALL");
string = Replace(string,"Mta ","MTA ","ALL");
string = Replace(string,"Mti ","MTI ","ALL");
string = Replace(string,"Qpe ","QPE ","ALL");
string = Replace(string," Ogc "," OGC ","ALL");
string = Replace(string,"Tci ","TCI ","ALL");
string = Replace(string,"The Cdl ","The CDL ","ALL");
string = Replace(string,"The Mbf ","The MBF","ALL");
string = Replace(string,"Lpn","LPN","ALL");
string = Replace(string,"Cvph ","CVPH ","ALL");
string = Replace(string,"Dch ","DCH ","ALL");
string = Replace(string,"Bmr ","BMR ","ALL");
string = Replace(string,"Isim ","ISIM ","ALL");
string = Replace(string,"Ush ","USH ","ALL"); //not working 89794

/* contractions */
string = Replace(string," Mgt"," Management","ALL");
string = Replace(string,"Trng","Training","ALL");
string = Replace(string,"Xray","X-Ray","ALL");
string = Replace(string," Sch "," School ","ALL");
string = Replace(string," Dba "," dba ","ALL");

/* specific names with special case */
string = Replace(string,"Mcc","McC","ALL");
string = Replace(string,"Mcd","McD","ALL");
string = Replace(string,"Mch","McH","ALL");
string = Replace(string,"Mcg","McG","ALL");
string = Replace(string,"Mci","McI","ALL");
string = Replace(string,"Mck","McK","ALL");
string = Replace(string,"Mcl","McL","ALL");
string = Replace(string,"Mcm","McM","ALL");
string = Replace(string,"Mcn","McN","ALL");
string = Replace(string,"Mcp","McP","ALL");

/* adding punctuation */
string = Replace(string," Inc",", Inc","ALL");
string = Replace(string,"Ft ","Ft. ","ALL");
string = Replace(string,"St ","St. ","ALL");
string = Replace(string,"Mt ","Mt. ","ALL");

string = Replace(string,"'S ","'s ","ALL");
return string;
}
</cfscript>
<cfoutput>#GetFileFromPath(GetCurrentTemplatePath())#</cfoutput>
