/*ADOBE SYSTEMS INCORPORATED
Copyright 2012 Adobe Systems Incorporated
All Rights Reserved.

NOTICE:  Adobe permits you to use, modify, and distribute this file in accordance with the
terms of the Adobe license agreement accompanying it.  If you have received this file from a
source other than Adobe, then your use, modification, or distribution of it requires the prior
written permission of Adobe.*/
cfinitgrid=function(){
Ext.override(Ext.form.field.Number,{decimalPrecision:6});
if(!ColdFusion.Grid){
ColdFusion.Grid={};
}
var $G=ColdFusion.Grid;
if(!$G.GridBindelementsMap){
$G.GridBindelementsMap={};
}
var $L=ColdFusion.Log;
$G.init=function(id,name,_400,_401,edit,_403,_404,_405,_406,_407,_408,_409,_40a,_40b,_40c,_40d,_40e,_40f,_410,_411,_412,_413,_414,_415,_416,_417,_418,_419,_41a,_41b){
var grid;
var _41d;
var _41e=false;
if(_40f&&typeof (_40f)!="undefined"){
_41d=_40f;
_41e=true;
}else{
_41d="rowmodel";
_41d=new Ext.selection.RowModel({mode:"MULTI"});
}
var _41f=_406;
var _420={store:_407,columns:_406,selModel:_41d,autoSizeColumns:_404,autoSizeHeaders:_404,stripeRows:_40a,autoExpandColumnId:_405};
if(_419!=null&&typeof _419!="undefined"){
_420.plugins=_419;
}
var _421=ColdFusion.objectCache[id];
var _422=document.getElementById(_421.gridId);
if(_422!=null){
var _423=_422.style.cssText;
if(typeof _423=="undefined"){
_423="";
}
_423="width:"+_408+"px;"+_423;
_422.style.cssText=_423;
}
_420.width=_408;
if(_404===true){
_420.viewConfig={forceFit:true};
_420.forceFit=true;
}else{
if(_40f&&typeof (_40f)!="undefined"){
_420.autoExpandColumn=_405;
}else{
_420.autoExpandColumn=_405;
}
}
if(_409){
_420.height=_409;
}else{
_420.autoHeight=true;
var _424=".x-grid3-header {position: relative;}";
Ext.util.CSS.createStyleSheet(_424,"_cf_grid"+id);
}
if(_411&&typeof (_411)!="undefined"){
_420.features={ftype:"grouping",groupHeaderTpl:"{columnName}: {groupValue} ({rows.length} items)"};
}
_420.title=_412;
_420.collapsible=_410;
if(_410&&_412==null){
_420.title="  ";
}
var _425=ColdFusion.objectCache[id];
_425.bindOnLoad=_403;
_425.dynamic=_401;
_425.styles=_40b;
_425.grouping=_411;
_425.onLoadFunction=_418;
_425.multiRowSelection=_41e;
_420.renderTo=_425.gridId;
Ext.onReady(function(){
_420.dockedItems={xtype:"toolbar",dock:"top"};
_420.tbar=new Ext.Toolbar({hidden:true});
if(_401){
_420.bbar=new Ext.PagingToolbar({pageSize:_40c,store:_407});
if(_416&&(_413||_414)){
var _426=_420.bbar;
if(_413){
_426.add({xtype:"button",text:_413,handler:$G.insertRow,scope:_425});
_426.add({xtype:"button",text:" save ",handler:$G.saveNewRecord,scope:_425});
_426.add({xtype:"button",text:" cancel ",handler:$G.cancelNewRecord,scope:_425});
}
if(_414){
_426.add({xtype:"button",text:_414,handler:$G.deleteRow,scope:_425});
}
}
}
if(edit&&!_401){
var bbar=new Ext.Toolbar();
if(_413||_414){
if(_413){
bbar.add({xtype:"button",text:_413,handler:$G.insertRow,scope:_425});
}
if(_414){
bbar.add({xtype:"button",text:_414,handler:$G.deleteRow,scope:_425});
}
}else{
var bbar=new Ext.Toolbar({hidden:true});
}
_420.bbar=bbar;
}
_407.pageSize=_40c;
var fn=function(){
grid=Ext.create("Ext.grid.Panel",_420);
$G.Ext_caseInsensitive_sorting();
_407.addListener("load",$G.Actions.onLoad,_425,{delay:50});
grid.view.addListener("beforeshow",function(menu){
var _42a=_41f.getColumnCount();
for(var i=0;i<_42a;i++){
if("CFGRIDROWINDEX"==_41f.getDataIndex(i)){
menu.remove(menu.items["items"][i]);
break;
}
}
},this);
_425.grid=grid;
if(!_401){
_407.addListener("load",$G.Actions.onLoad,_425,{delay:50});
_407.load();
}
if(_401){
_407._cf_errorHandler=_417;
_407.proxy._cf_actions=_425;
_407.load({params:{start:0,limit:_40c}});
}else{
$G.applyStyles(_425);
}
if(_41a){
ColdFusion.Bind.register(_41a,{actions:_425},$G.bindHandler,false);
}
$L.info("grid.init.created","widget",[id]);
_425.init(id,name,_400,_415,_401,edit,_416,_417,_40e,_40c,_40d,_411);
};
if(_401&&_41b){
setTimeout(fn,0);
}else{
fn();
}
});
};
$G.applyStyles=function(_42c){
Ext.util.CSS.createStyleSheet(_42c.styles);
_42c.stylesApplied=true;
};
$G.bindHandler=function(e,_42e){
$G.refresh(_42e.actions.id);
};
$G.bindHandler._cf_bindhandler=true;
$G.refresh=function(_42f,_430){
var _431=ColdFusion.objectCache[_42f];
if(_431&&$G.Actions.prototype.isPrototypeOf(_431)==true){
var _432=_431.grid.getStore();
if(_431.dynamic){
_431.editOldValue=null;
_431.selectedRow=-1;
var bind=$G.GridBindelementsMap[_42f];
if(bind){
var url=_432.proxy.url;
var _435=bind.split(";");
for(i=0;i<_435.length;i++){
var _436=_435[i].split(",");
indx=url.indexOf(_436[0]+"=");
url1=url.substring(0,indx);
nxtindx=url.indexOf("&",indx);
url2=url.substring(nxtindx);
var eval=ColdFusion.Bind.getBindElementValue(_436[1],_436[2],_436[3]);
url=url1+"&"+_436[0]+"="+eval+url2;
}
_432.proxy.url=url;
}
if(_430){
_432.lastOptions.page=1;
_432.currentPage=1;
_432.reload();
}else{
_432.reload({params:{start:0,limit:_431.pageSize}});
}
}
}else{
ColdFusion.handleError(null,"grid.refresh.notfound","widget",[_42f],null,null,true);
return;
}
if(_431.multiRowSelection){
}
$L.info("grid.refresh.success","widget",[_42f]);
};
$G.Ext_caseInsensitive_sorting=function(){
Ext.data.Store.prototype.sortData=function(f,_439){
_439=_439||"ASC";
var st=this.fields.get(f).sortType;
var fn=function(r1,r2){
var v1=st(r1.data[f]),v2=st(r2.data[f]);
if(v1.toLowerCase){
v1=v1.toLowerCase();
v2=v2.toLowerCase();
}
return v1>v2?1:(v1<v2?-1:0);
};
this.data.sort(_439,fn);
if(this.snapshot&&this.snapshot!=this.data){
this.snapshot.sort(_439,fn);
}
};
};
$G.getTopToolbar=function(_43f){
var _440=ColdFusion.objectCache[_43f];
if(!_440){
ColdFusion.handleError(null,"grid.getTopToolbar.notfound","widget",[_43f],null,null,true);
return;
}
return _440.grid.getDockedItems()[1];
};
$G.showTopToolbar=function(_441){
var _442=ColdFusion.objectCache[_441];
if(!_442){
ColdFusion.handleError(null,"grid.showTopToolbar.notfound","widget",[_441],null,null,true);
return;
}
var tbar=_442.grid.getDockedItems()[1];
if(!tbar){
ColdFusion.handleError(null,"grid.showTopToolbar.toolbarNotDefined","widget",[_441],null,null,true);
return;
}
tbar.show();
};
$G.hideTopToolbar=function(_444){
var _445=ColdFusion.objectCache[_444];
if(!_445){
ColdFusion.handleError(null,"grid.hideTopToolbar.notfound","widget",[_444],null,null,true);
return;
}
var tbar=_445.grid.getDockedItems()[1];
if(!tbar){
ColdFusion.handleError(null,"grid.hideTopToolbar.toolbarNotDefined","widget",[_444],null,null,true);
return;
}
tbar.hide();
};
$G.refreshTopToolbar=function(_447){
var _448=ColdFusion.objectCache[_447];
if(!_448){
ColdFusion.handleError(null,"grid.refreshTopToolbar.notfound","widget",[_447],null,null,true);
return;
}
var tbar=_448.grid.getDockedItems()[1];
if(!tbar){
ColdFusion.handleError(null,"grid.refreshTopToolbar.toolbarNotDefined","widget",[_447],null,null,true);
return;
}
tbar.doLayout();
if(tbar.isVisible()==false){
tbar.show();
}
};
$G.getBottomToolbar=function(_44a){
var _44b=ColdFusion.objectCache[_44a];
if(!_44b){
ColdFusion.handleError(null,"grid.getBottomToolbar.notfound","widget",[_44a],null,null,true);
return;
}
return _44b.grid.getDockedItems()[_44b.grid.getDockedItems().length-1];
};
$G.showBottomToolbar=function(_44c){
var _44d=ColdFusion.objectCache[_44c];
if(!_44d){
ColdFusion.handleError(null,"grid.showBottomToolbar.notfound","widget",[_44c],null,null,true);
return;
}
var tbar=_44d.grid.getDockedItems()[_44d.grid.getDockedItems().length-1];
if(!tbar){
ColdFusion.handleError(null,"grid.showBottomToolbar.toolbarNotDefined","widget",[_44c],null,null,true);
return;
}
tbar.show();
};
$G.hideBottomToolbar=function(_44f){
var _450=ColdFusion.objectCache[_44f];
if(!_450){
ColdFusion.handleError(null,"grid.hideBottomToolbar.notfound","widget",[_44f],null,null,true);
return;
}
var tbar=_450.grid.getDockedItems()[_450.grid.getDockedItems().length-1];
if(!tbar){
ColdFusion.handleError(null,"grid.hideBottomToolbar.toolbarNotDefined","widget",[_44f],null,null,true);
return;
}
tbar.hide();
};
$G.refreshBottomToolbar=function(_452){
var _453=ColdFusion.objectCache[_452];
if(!_453){
ColdFusion.handleError(null,"grid.refreshBottomToolbar.notfound","widget",[_452],null,null,true);
return;
}
var tbar=_453.grid.getDockedItems()[_453.grid.getDockedItems().length-1];
if(!tbar){
ColdFusion.handleError(null,"grid.refreshBottomToolbar.toolbarNotDefined","widget",[_452],null,null,true);
return;
}
tbar.doLayout();
if(tbar.isVisible()==false){
tbar.show();
}
};
$G.sort=function(_455,_456,_457){
var _458=ColdFusion.objectCache[_455];
if(!_458){
ColdFusion.handleError(null,"grid.sort.notfound","widget",[_455],null,null,true);
return;
}
_456=_456.toUpperCase();
var _459=-1;
var _45a=_458.grid.columns;
for(var i=0;i<_45a.length-1;i++){
if(_456==_45a[i].colName){
_459=i;
break;
}
}
if(_459==-1){
ColdFusion.handleError(null,"grid.sort.colnotfound","widget",[_456,_455],null,null,true);
return;
}
if(!_457){
_457="ASC";
}
_457=_457.toUpperCase();
if(_457!="ASC"&&_457!="DESC"){
ColdFusion.handleError(null,"grid.sort.invalidsortdir","widget",[_457,_455],null,null,true);
return;
}
var _45c=_458.grid.getStore();
_45c.sort(_456,_457);
};
$G.getGridObject=function(_45d){
if(!_45d){
ColdFusion.handleError(null,"grid.getgridobject.missinggridname","widget",null,null,null,true);
return;
}
var _45e=ColdFusion.objectCache[_45d];
if(_45e==null||$G.Actions.prototype.isPrototypeOf(_45e)==false){
ColdFusion.handleError(null,"grid.getgridobject.notfound","widget",[_45d],null,null,true);
return;
}
return _45e.grid;
};
$G.getSelectedRows=function(_45f){
if(!_45f){
ColdFusion.handleError(null,"grid.getSelectedRowData.missinggridname","widget",null,null,null,true);
return;
}
var _460=ColdFusion.objectCache[_45f];
var _461=new Array();
var _462=_460.grid.getSelectionModel();
var _463=_462.selected;
var _464=_460.grid.columns;
var _465=0;
if(_460.multiRowSelection===true&&_460.dynamic===false){
_465++;
}
for(i=0;i<_463.length;i++){
var _466=_463.items[i].data;
var _467={};
for(var _468=_465;_468<_464.length-1;_468++){
var key=_464[_468].dataIndex;
_467[key]=_466[key];
}
_461[i]=_467;
}
return _461;
};
$G.clearSelectedRows=function(_46a){
if(!_46a){
ColdFusion.handleError(null,"grid.getSelectedRowData.missinggridname","widget",null,null,null,true);
return;
}
var _46b=ColdFusion.objectCache[_46a];
var _46c=_46b.grid.getSelectionModel();
_46c.deselectAll();
if(_46b.multiRowSelection){
}
};
$G.Actions=function(_46d){
this.gridId=_46d;
this.init=$G.Actions.init;
this.onChangeHandler=$G.Actions.onChangeHandler;
this.onChangeHandler_MultiRowsDelete=$G.Actions.onChangeHandler_MultiRowsDelete;
this.selectionChangeEvent=new ColdFusion.Event.CustomEvent("cfGridSelectionChange",_46d);
this.fireSelectionChangeEvent=$G.fireSelectionChangeEvent;
this._cf_getAttribute=$G.Actions._cf_getAttribute;
this._cf_register=$G.Actions._cf_register;
this.loaded=false;
};
$G.Actions.init=function(id,_46f,_470,_471,_472,edit,_474,_475,_476,_477,_478,_479){
this.id=id;
this.gridName=_46f;
this.formId=_470;
this.form=document.getElementById(_470);
this.cellClickInfo=_471;
this.edit=edit;
this.onChangeFunction=_474;
this.onErrorFunction=_475;
this.preservePageOnSort=_476;
this.pageSize=_477;
this.selectedRow=-1;
this.selectOnLoad=_478;
this.grouping=_479;
this.grid.addListener("cellclick",$G.cellClick,this,true);
this.editField=document.createElement("input");
this.editField.setAttribute("name",_46f);
this.editField.setAttribute("type","hidden");
this.form.appendChild(this.editField);
if(edit){
if(!_472){
var _47a=this.grid.columns;
this.editFieldPrefix="__CFGRID__EDIT__=";
var i=0;
var _47c=_47a.length-1;
if(this.multiRowSelection===true&&this.dynamic===false){
i++;
_47c--;
}
this.editFieldPrefix+=_47c+$G.Actions.fieldSep;
var _47d=true;
for(i;i<_47a.length-1;i++){
if(!_47d){
this.editFieldPrefix+=$G.Actions.fieldSep;
}
this.editFieldPrefix+=_47a[i].colName;
this.editFieldPrefix+=$G.Actions.valueSep;
if(_47a[i].getEditor()){
this.editFieldPrefix+="Y";
}else{
this.editFieldPrefix+="N";
}
_47d=false;
}
this.editFieldPrefix+=$G.Actions.fieldSep;
}
this.editFieldState=[];
this.editFieldState.length=this.grid.getStore().getTotalCount();
$G.Actions.computeEditField(this);
this.insertInProgress=false;
this.insertEvent=null;
this.grid.addListener("beforeedit",$G.Actions.beforeEdit,this);
this.grid.addListener("edit",$G.Actions.afterEdit,this,true);
}
if(_472){
this.grid.getStore().addListener("beforeload",$G.Actions.beforeLoad,this,true);
}
this.grid.getSelectionModel().addListener("select",$G.rowSelect,this,true);
this.grid.getSelectionModel().addListener("beforerowselect",$G.beforeRowSelect,this,true);
};
$G.Actions.beforeLoad=function(_47e,_47f){
var _480=_47e.sortInfo;
var _481=(_47f.sorters[0]&&_47f.sorters[0].property!=this.sortCol);
if(_481&&!this.preservePageOnSort){
_47f.start=0;
_47f.page=1;
_47e.currentPage=1;
}
if(_47f.sorters[0]){
this.sortCol=_47f.sorters[0].property;
this.sortDir=_47f.sorters[0].direction;
}
};
$G.Actions.onLoad=function(_482){
this.editOldValue=null;
this.selectedRow=-1;
this.insertInProgress=false;
var _483=0;
if((this.bindOnLoad||!this.dynamic)&&this.selectOnLoad&&!this.grouping&&(_482.data&&_482.data.length)){
this.grid.getSelectionModel().select(_483,false);
}
if(!this.gridRendered&&this.onLoadFunction&&typeof this.onLoadFunction=="function"){
this.gridRendered=true;
this.onLoadFunction.call(null,this.grid);
}
$G.applyStyles(_482);
try{
var _484=Ext.ComponentQuery.query("tabpanel");
if(_484&&this.grid&&this.loaded==false){
for(var i=0;i<_484.length;i++){
if(_484[i].body.dom.innerHTML.indexOf(this.grid.id)>0){
_484[i].doComponentLayout();
this.loaded=true;
}
}
}
}
catch(exception){
}
};
$G.Actions._cf_getAttribute=function(_486){
_486=_486.toUpperCase();
var _487=this.selectedRow;
var _488=null;
if(_487!=0&&(!_487||_487==-1)){
return _488;
}
var ds=this.grid.getStore();
var _48a=(this.dynamic)?ds.getAt(_487):ds.getById(_487);
_488=_48a.get(_486);
return _488;
};
$G.Actions._cf_register=function(_48b,_48c,_48d){
this.selectionChangeEvent.subscribe(_48c,_48d);
};
$G.rowSelect=function(_48e,_48f,row){
var _491="";
var _492=_48e.selected.items;
if(_492.length==0){
return;
}
var _493=_492[0].get("CFGRIDROWINDEX")||row;
if(this.selectedRow!=_493){
this.selectedRow=_493;
var _494=true;
for(col in _492[0].data){
if(col=="CFGRIDROWINDEX"){
continue;
}
if(typeof col=="undefined"||col=="undefined"){
continue;
}
if(!_494){
_491+="; ";
}
_491+="__CFGRID__COLUMN__="+col+"; ";
_491+="__CFGRID__DATA__="+_492[0].data[col];
_494=false;
}
this.fireSelectionChangeEvent();
this.insertInProgress=false;
}
};
$G.beforeRowSelect=function(_495,row){
var ds=this.grid.getStore();
var _498=ds.getAt(row);
return !$G.isNullRow(_498.data);
};
$G.isNullRow=function(data){
var _49a=true;
for(col in data){
if(data[col]!=null){
_49a=false;
break;
}
}
return _49a;
};
$G.fireSelectionChangeEvent=function(){
$L.info("grid.fireselectionchangeevent.fire","widget",[this.id]);
this.selectionChangeEvent.fire();
};
$G.cellClick=function(grid,td,_49d,_49e,tr,_4a0,e,_4a2){
var _4a3=this.cellClickInfo.colInfo[_49d];
if(_4a3){
var _4a4=grid.getSelectionModel().selected;
var url;
if(_4a4.items.length>0&&_4a4.items[0].raw){
url=_4a4.items[0].raw[_4a3.href.toUpperCase()];
}
if(!url){
url=_4a3.href;
}
var _4a6=_4a3.hrefKey;
var _4a7=_4a3.target;
var _4a8=this.appendKey;
if(this.cellClickInfo.appendKey){
var _4a9;
if(_4a6||_4a6==0){
var _4aa=grid.getStore().getAt(_4a0);
var _4ab=grid.panel.columns[_4a6].dataIndex;
_4a9=_4aa.get(_4ab);
}else{
var _4ac=this.grid.columns;
_4a9=_4a4.items[0].get(_4ac[0].dataIndex);
for(var i=1;i<_4ac.length-1;i++){
_4a9+=","+_4a4.items[0].get(_4ac[i].dataIndex);
}
}
if(url.indexOf("?")!=-1){
url+="&CFGRIDKEY="+_4a9;
}else{
url+="?CFGRIDKEY="+_4a9;
}
}
if(_4a7){
_4a7=_4a7.toLowerCase();
if(_4a7=="_top"){
_4a7="top";
}else{
if(_4a7=="_parent"){
_4a7="parent";
}else{
if(_4a7=="_self"){
_4a7=window.name;
}else{
if(_4a7=="_blank"){
window.open(encodeURI(url));
return;
}
}
}
}
if(!parent[_4a7]){
ColdFusion.handleError(null,"grid.cellclick.targetnotfound","widget",[_4a7]);
return;
}
parent[_4a7].location=encodeURI(url);
}else{
window.location=encodeURI(url);
}
}
};
$G.insertRow=function(){
if(this.insertInProgress&&this.dynamic){
ColdFusion.handleError(null,"Multiple row insert is not supported","Grid",[this.gridId],null,null,true);
return;
}
var _4ae={action:"I",values:[]};
var _4af=this.grid.columns;
var _4b0=this.grid.getStore();
var _4b1={};
var _4b2="{[";
for(var i=0;i<_4af.length-1;i++){
var _4b4="";
_4ae.values[i]=[_4b4,_4b4];
_4b1[_4af[i].dataIndex]=_4b4;
_4b2=_4b2+_4af[i].colName+":'"+_4b4+"',";
}
_4b1["CFGRIDROWINDEX"]=_4b0.getCount()+1;
_4b2=_4b2+"CFGRIDROWINDEX:'"+(_4b0.getCount()+1)+"']}";
_4b0.add(_4b2);
_4b0.getAt(_4b0.getCount()-1).data["CFGRIDROWINDEX"]=_4b0.getCount();
if(this.dynamic==true){
this.selectedRow=_4b0.getCount();
}
this.editFieldState.push(_4ae);
this.grid.getSelectionModel().select(_4b0.getCount()-1);
this.insertInProgress=true;
$G.Actions.computeEditField(this);
};
$G.saveNewRecord=function(){
if(!this.insertInProgress){
return;
}
var _4b5=this.selectedRow;
var _4b6=this.insertEvent;
if(_4b5==-1){
return;
}
if(this.onChangeFunction){
this.onChangeHandler("I",_4b5-1,_4b6,$G.insertRowCallback);
}else{
if(this.dynamic==false){
var _4b7=this.grid.getStore();
var _4b8=_4b6.record;
var _4b9=new Array(1);
_4b9[0]=_4b8;
var _4ba=_4b7.getAt(this.selectedRow-1);
_4b7.remove(_4ba);
_4b7.add(_4b9);
}
}
this.insertInProgress=false;
this.insertEvent=null;
};
$G.cancelNewRecord=function(){
if(!this.insertInProgress){
return;
}
this.editFieldState.pop();
var _4bb=this.grid.getStore();
var _4bc=_4bb.getAt(this.selectedRow-1);
_4bb.remove(_4bc);
this.insertInProgress=false;
this.insertEvent=null;
this.selectedRow=this.selectedrow-1;
};
$G.deleteRow=function(){
var _4bd=null;
var _4be;
if(this.multiRowSelection===true){
var _4bf=this.grid.getSelectionModel();
_4bd=_4bf.selected;
}
_4bd=this.grid.getSelectionModel().getSelection();
if(_4bd!=null&&_4bd.length<2){
_4bd=null;
}
if(_4bd==null){
_4be=this.selectedRow;
}
if(_4be==-1&&_4bd==null){
return;
}
if(this.onChangeFunction){
if(_4bd!=null){
this.onChangeHandler_MultiRowsDelete("D",_4bd,null,$G.deleteRowCallback);
}else{
this.onChangeHandler("D",_4be,null,$G.deleteRowCallback);
}
}else{
if(!this.dynamic){
var _4c0=this.grid.getStore();
if(_4bd!=null){
for(i=0;i<_4bd.length;i++){
var _4c1=_4c0.indexOf(_4bd[i]);
var _4c2=this.editFieldState[_4c1];
if(_4c2){
_4c2.action="D";
}else{
_4c2=$G.Actions.initEditState(this,"D",_4bd[i],_4c1+1);
}
}
for(i=0;i<_4bd.length;i++){
_4c0.remove(_4bd[i]);
}
}else{
var _4c2=this.editFieldState[_4be-1];
if(_4c2){
_4c2.action="D";
}else{
var _4c3=this.grid.getStore().getById(_4be);
_4c2=$G.Actions.initEditState(this,"D",_4c3,_4be);
}
_4c0.remove(this.grid.getSelectionModel().getSelection());
}
$G.Actions.computeEditField(this);
this.grid.editingPlugin.completeEdit();
this.selectedRow=-1;
}
}
};
$G.deleteRowCallback=function(_4c4,_4c5){
var _4c6=_4c5._cf_grid.getStore();
var _4c7=_4c5._cf_grid_properties;
var _4c5=_4c6.lastOptions;
var key="start";
if(_4c6.getCount()==1){
if(_4c5.start>=_4c5.limit){
_4c5.start=_4c5.start-_4c5.limit;
}
_4c5.page=_4c5.page-1;
_4c6.reload(_4c5);
}else{
_4c6.reload();
}
if(_4c7.multiRowSelection){
var _4c9=_4c7.grid.getView().headerCt(0);
if(_4c9!=null){
var _4ca=Ext.Element.get(_4c9).first();
if(_4ca){
_4ca.replaceClass("x-grid3-hd-checker-on");
}
}
}
};
$G.insertRowCallback=function(_4cb,_4cc){
var _4cd=_4cc._cf_grid.getStore();
var _4ce=_4cc._cf_grid.actions;
_4cd.reload();
};
$G.Actions.beforeEdit=function(_4cf,e,_4d1){
if($G.isNullRow(e.record.data)){
return false;
}
this.editColumn=e.column;
this.editOldValue=e.value;
};
$G.Actions.afterEdit=function(_4d2,_4d3,_4d4){
var _4d5=_4d3.value;
if(_4d5==this.editOldValue){
return;
}
if(this.insertInProgress==false&&this.onChangeFunction){
this.onChangeHandler("U",this.selectedRow,_4d3);
}else{
if(!this.dynamic){
rowidx=_4d3.rowIdx;
if(!rowidx&&rowidx!=0){
rowidx=_4d3.row;
}
var _4d6=$G.computeActualRow_editField(this.editFieldState,_4d3.record.data.CFGRIDROWINDEX);
var _4d7=this.editFieldState[_4d6-1];
var _4d8=_4d3.colIdx;
if(!_4d8&&_4d8!=0){
_4d8=_4d3.column;
}
if(_4d7){
if(this.multiRowSelection===true&&this.insertInProgress==true){
_4d8=_4d8-1;
}
_4d7.values[_4d8][1]=_4d5;
}else{
var _4d9=this.grid.getStore().getById(_4d3.record.data.CFGRIDROWINDEX);
_4d7=$G.Actions.initEditState(this,"U",_4d9,_4d6);
var _4da=this.editOldValue+"";
if(_4d3.column.type=="date"){
if(_4da&&typeof _4da=="string"){
_4da=new Date(_4da);
}
var _4db="F, j Y H:i:s";
if(_4d3.column&&_4d3.column.format){
_4db=_4d3.column.format;
}
_4d7.values[_4d8][1]=Ext.Date.format(_4d5,_4db);
_4d7.values[_4d8][0]=_4da?Ext.Date.format(_4da,_4db):_4da;
}else{
_4d7.values[_4d8][0]=_4da;
_4d7.values[_4d8][1]=_4d5;
}
}
$G.Actions.computeEditField(this);
}
}
this.editOldValue=null;
this.fireSelectionChangeEvent();
};
$G.computeActualRow_editField=function(_4dc,_4dd){
if(_4dc.length==_4dd){
return _4dd;
}
var _4de=0;
var _4df=0;
for(;_4df<_4dc.length&&_4de<_4dd;_4df++){
var _4e0=_4dc[_4df];
if(!_4e0||_4e0.action!="D"){
_4de++;
}
}
return _4df;
};
$G.Actions.onChangeHandler=function(_4e1,_4e2,_4e3,_4e4){
var _4e5={};
var _4e6={};
var data="";
if(null==_4e3){
data=this.grid.getStore().getAt(_4e2).data;
}else{
data=_4e3?_4e3.record.data:this.grid.getStore().getAt(_4e2).data;
}
for(col in data){
_4e5[col]=data[col];
}
if(_4e1=="U"){
if((_4e3.value==null||_4e3.value=="")&&(_4e3.originalValue==null||_4e3.originalValue=="")){
return;
}
if(_4e3.value&&_4e3.column.type=="date"){
if(typeof _4e3.originalValue=="string"){
var _4e8=new Date(_4e3.originalValue);
}
if(_4e8!=null&&_4e8.getElapsed(_4e3.value)==0){
return;
}else{
_4e5[_4e3.field]=_4e3.originalValue;
var _4e9="F, j Y H:i:s";
if(_4e3.column.format){
_4e9=_4e3.column.format;
}
_4e6[_4e3.field]=Ext.Date.format(_4e3.value,_4e9);
}
}else{
_4e5[_4e3.field]=_4e3.originalValue;
_4e6[_4e3.field]=_4e3.value;
}
}
this.onChangeFunction(_4e1,_4e5,_4e6,_4e4,this.grid,this.onErrorFunction,this);
};
$G.Actions.onChangeHandler_MultiRowsDelete=function(_4ea,_4eb,_4ec,_4ed){
var _4ee=new Array();
var _4ef={};
for(i=0;i<_4eb.length;i++){
_4ee[i]=_4eb.items[i].data;
}
this.onChangeFunction(_4ea,_4ee,_4ef,_4ed,this.grid,this.onErrorFunction,this);
};
$G.Actions.initEditState=function(_4f0,_4f1,_4f2,_4f3){
var _4f4={action:_4f1,values:[]};
var _4f5=_4f0.grid.columns;
var _4f6=_4f5.length-1;
_4f4.values.length=_4f6;
var i=0;
if(_4f0.multiRowSelection===true&&_4f0.dynamic===false){
i=i++;
}
for(i;i<_4f6;i++){
var _4f8=_4f2.get(_4f5[i].colName);
_4f4.values[i]=[_4f8,_4f8];
}
_4f0.editFieldState[_4f3-1]=_4f4;
return _4f4;
};
$G.Actions.fieldSep=eval("'\\u0001'");
$G.Actions.valueSep=eval("'\\u0002'");
$G.Actions.nullValue=eval("'\\u0003'");
$G.Actions.computeEditField=function(_4f9){
if(_4f9.dynamic){
return;
}
var _4fa=_4f9.editFieldPrefix;
var _4fb=_4f9.editFieldState;
var _4fc=_4f9.grid.columns;
var _4fd=0;
var _4fe="";
for(var i=0;i<_4fb.length;i++){
var _500=_4fb[i];
if(_500){
_4fd++;
_4fe+=$G.Actions.fieldSep;
_4fe+=_500.action+$G.Actions.valueSep;
var _501=_500.values;
if(_4f9.multiRowSelection===true&&_4f9.dynamic===false&&_500.action!="I"){
_501=_501.slice(1,_501.length);
}
for(var j=0;j<_501.length;j++){
if(j>0){
_4fe+=$G.Actions.valueSep;
}
var _503=($G.Actions.isNull(_501[j][0]))?$G.Actions.nullValue:_501[j][0];
var _504=($G.Actions.isNull(_501[j][1]))?$G.Actions.nullValue:_501[j][1];
var _505=j;
if(_4f9.multiRowSelection===true){
_505++;
}
if(_4fc[_505].getEditor()&&_504==$G.Actions.nullValue&&_4fc[_505].getEditor().xtype=="checkbox"){
_504="0";
}
if(_500.action!="I"||(_500.action=="I"&&_4fc[_505].getEditor())){
_4fe+=_504;
if(_500.action=="U"&&_4fc[_505].getEditor()){
_4fe+=$G.Actions.valueSep+_503;
}
}
}
}
}
_4fa+=_4fd+_4fe;
_4f9.editField.setAttribute("value",_4fa);
};
$G.Actions.isNull=function(val){
var ret=(val==null||typeof (val)=="undefined"||val.length==0);
return ret;
};
$G.loadData=function(data,_509){
_509._cf_gridDataProxy.loadResponse(data,_509);
var _50a=ColdFusion.objectCache[_509._cf_gridname];
$G.applyStyles(_50a);
$L.info("grid.loaddata.loaded","widget",[_509._cf_gridname]);
if($G.Actions.isNull(data.TOTALROWCOUNT)==false&&data.TOTALROWCOUNT==0){
_50a.fireSelectionChangeEvent();
}
};
$G.printObject=function(obj){
var str="";
for(key in obj){
str=str+"  "+key+"=";
value=obj[key];
str+=value;
}
return str;
};
$G.formatBoolean=function(v,p,_50f){
return "<div class=\"x-grid3-check-col"+(v?"-on":"")+" x-grid3-cc-"+this.id+"\">&#160;</div>";
};
$G.formatDate=function(_510,p,_512){
if(_510&&!_510.dateFormat){
_510=new Date(_510);
}
var _513=this.dateFormat?this.dateFormat:"m/d/y";
return _510?Ext.Date.dateFormat(_510,_513):"";
};
$G.convertDate=function(_514,p,_516){
if(_514&&!_514.dateFormat){
_514=new Date(_514);
}
var _517=this.dateFormat?this.dateFormat:"m/d/y";
return _514;
};
$G.ExtProxy=function(_518,_519){
this.api={load:true,create:undefined,save:undefined,destroy:undefined};
$G.ExtProxy.superclass.constructor.call(this);
this.bindHandler=_518;
this.errorHandler=_519;
};
Ext.extend($G.ExtProxy,Ext.data.DataProxy,{_cf_firstLoad:true,load:function(_51a,_51b,_51c,_51d,arg){
if(!this._cf_actions.bindOnLoad){
var _51f={"_cf_reader":_51b,"_cf_grid_errorhandler":this.errorHandler,"_cf_scope":_51d,"_cf_gridDataProxy":this,"_cf_gridname":this._cf_gridName,"_cf_arg":arg,"_cf_callback":_51c,"ignoreData":true};
var data=[];
for(i=0;i<_51a.limit;i++){
data.push(new Ext.data.Record({}));
}
this.loadResponse(data,_51f);
this._cf_actions.bindOnLoad=true;
}else{
var _521=(_51a.start/_51a.limit)+1;
if(!_51a.sort){
_51a.sort="";
}
if(!_51a.dir){
_51a.dir="";
}
this.bindHandler(this,_521,_51a.limit,_51a.sort,_51a.dir,this.errorHandler,_51c,_51d,arg,_51b);
}
},loadResponse:function(data,_523){
var _524=null;
if(_523.ignoreData){
_524={success:true,records:data,totalRecords:data.length};
}else{
var _525;
if(!data){
_525="grid.extproxy.loadresponse.emptyresponse";
}else{
if(!data.TOTALROWCOUNT&&data.TOTALROWCOUNT!=0){
_525="grid.extproxy.loadresponse.totalrowcountmissing";
}else{
if(!ColdFusion.Util.isInteger(data.TOTALROWCOUNT)){
_525="grid.extproxy.loadresponse.totalrowcountinvalid";
}else{
if(!data.QUERY){
_525="grid.extproxy.loadresponse.querymissing";
}else{
if(!data.QUERY.COLUMNS||!ColdFusion.Util.isArray(data.QUERY.COLUMNS)||!data.QUERY.DATA||!ColdFusion.Util.isArray(data.QUERY.DATA)||(data.QUERY.DATA.length>0&&!ColdFusion.Util.isArray(data.QUERY.DATA[0]))){
_525="grid.extproxy.loadresponse.queryinvalid";
}
}
}
}
}
if(_525){
ColdFusion.handleError(_523._cf_grid_errorHandler,_525,"widget");
this.fireEvent("loadexception",this,_523,data,e);
return;
}
_524=_523._cf_reader.readRecords(data);
}
this.fireEvent("load",this,_523,_523._cf_arg);
_523._cf_callback.call(_523._cf_scope,_524,_523._cf_arg,true);
},update:function(_526){
},updateResponse:function(_527){
}});
$G.ExtReader=function(_528){
this.recordType=Ext.data.Record.create(_528);
};
Ext.extend($G.ExtReader,Ext.data.DataReader,{readRecords:function(_529){
var _52a=[];
var cols=_529.QUERY.COLUMNS;
var data=_529.QUERY.DATA;
for(var i=0;i<data.length;i++){
var _52e={};
for(var j=0;j<cols.length;j++){
_52e[cols[j]]=data[i][j];
}
_52a.push(new Ext.data.Record(_52e));
}
return {success:true,records:_52a,totalRecords:_529.TOTALROWCOUNT};
}});
$G.CheckColumn=function(_530){
Ext.apply(this,_530);
if(!this.id){
this.id=Ext.id();
}
this.renderer=this.renderer.bind(this);
};
$G.findColumnIndex=function(grid,_532){
var _533=grid.headerCt.getGridColumns();
for(var i=0;i<_533.length;i++){
if(_533[i].dataIndex==_532){
return i;
}
}
};
$G.CheckColumn.prototype={init:function(grid){
this.grid=grid;
this.count=0;
this.columnIndex=$G.findColumnIndex(this.grid,this.dataIndex);
this.grid.on("render",function(){
var view=this.grid.getView();
if(this.editable==true){
this.grid.addListener("itemmousedown",this.onMouseDown,this);
}
},this);
},onMouseDown:function(thi,_538,item,_53a,e,_53c){
var t=e.target;
if(t.className&&t.className.indexOf("x-grid-cc-"+this.id)!=-1){
e.stopEvent();
var _53e=ColdFusion.clone(_538);
_53e.data=ColdFusion.clone(_538.data);
this.grid.getSelectionModel().select(_53a);
this.grid.getSelectionModel().fireEvent("rowselect",this.grid.getSelectionModel(),_53a);
this.grid.fireEvent("beforeedit",this,{grid:this.grid,row:_53a,record:_538,column:this.columnIndex,field:this.dataIndex,value:_538.data[this.dataIndex]});
_538.set(this.dataIndex,this.toggleBooleanValue(_538.data[this.dataIndex]));
this.grid.fireEvent("edit",this,{grid:this.grid,row:_53a,record:_53e,column:this.columnIndex,field:this.dataIndex,value:_538.data[this.dataIndex],originalValue:_53e.data[this.dataIndex]});
}
},toggleBooleanValue:function(v){
v=typeof v=="undefined"?"N":(typeof v=="string"?v.toUpperCase():v);
if(v==="Y"){
return "N";
}
if(v==="N"){
return "Y";
}
if(v===true){
return false;
}
if(v===false){
return true;
}
if(v===0){
return 1;
}
if(v===1){
return 0;
}
if(v==="YES"){
return "NO";
}
if(v==="NO"){
return "YES";
}
if(v==="T"){
return "F";
}
if(v==="F"){
return "T";
}
return "Y";
},renderer:function(v,p,_542){
p.css+=" x-grid-check-col-td";
var _543=false;
v=(typeof v=="string")?v.toUpperCase():v;
if(typeof v!="undefined"&&(v==1||v=="1"||v=="Y"||v=="YES"||v=="TRUE"||v===true||v==="T")){
_543=true;
}
return "<div style=\"background-repeat: no-repeat;background-position:center center;width:auto\" class=\"x-grid-cell-checker"+(_543!=true?"-off":"")+" x-grid-cc-"+this.id+"\">&#160;</div>";
}};
$G.convertBoolean=function(v,_545){
v=typeof v=="undefined"?"N":(typeof v=="string"?v.toUpperCase():v);
if(v==="Y"){
return "YES";
}
if(v==="N"){
return "NO";
}
if(v===true){
return "YES";
}
if(v===false){
return "NO";
}
if(v===0){
return "NO";
}
if(v===1){
return "YES";
}
if(v==="YES"){
return "YES";
}
if(v==="NO"){
return "NO";
}
if(v==="T"){
return "YES";
}
if(v==="F"){
return "NO";
}
if(v==="FALSE"){
return "NO";
}
if(v==""){
return "NO";
}
if(v.toUpperCase()=="NULL"){
return "NO";
}
return "YES";
};
Ext.define("MyReader",{extend:"Ext.data.reader.Json",alias:"reader.my-json",read:function(_546){
var _547=_546.responseText;
if(!_547){
_547=_546;
}
var _548="";
if(!this.proxy._cf_actions.bindOnLoad){
_548="{  totalrows:0, data :[] }";
this.proxy._cf_actions.bindOnLoad=true;
}else{
_548=$G.queryToJson(_547);
}
$G.applyStyles(this.proxy._cf_actions);
return this.callParent([Ext.decode(_548)]);
}});
Ext.define("customcfajax",{extend:"Ext.data.proxy.Ajax",alias:"proxy.customcfajax",getParams:function(_549){
params=this.callParent(arguments);
if(!(this.sortParam&&_549.sorters&&_549.sorters.length>0)){
params[this.sortParam]="";
params[this.directionParam]="ASC";
}
return params;
}});
Ext.define("Ext.data.proxy.JsProxy",{requires:["Ext.util.MixedCollection","Ext.Ajax"],extend:"Ext.data.proxy.Server",alias:"proxy.jsajax",alternateClassName:["Ext.data.HttpProxy","Ext.data.JsProxy"],actionMethods:{create:"POST",read:"GET",update:"POST",destroy:"POST"},binary:false,jsfunction:"",extraparams:[],getParams:function(_54a){
params=this.callParent(arguments);
if(!(this.sortParam&&_54a.sorters&&_54a.sorters.length>0)){
params[this.sortParam]="";
params[this.directionParam]="ASC";
}
return params;
},processResponse:function(_54b,_54c,_54d,_54e,_54f,_550){
var me=this,reader,result;
if(_54b===true){
reader=me.getReader();
reader.applyDefaults=_54c.action==="read";
result=reader.read(me.extractResponseData(_54e));
if(result.success!==false){
Ext.apply(_54c,{response:_54e,resultSet:result});
_54c.commitRecords(result.records);
_54c.setCompleted();
_54c.setSuccessful();
}else{
_54c.setException(result.message);
me.fireEvent("exception",this,_54e,_54c);
}
}else{
me.setException(_54c,_54e);
me.fireEvent("exception",this,_54e,_54c);
}
if(typeof _54f=="function"){
_54f.call(_550||me,_54c);
}
},doRequest:function(_552,_553,_554){
var me=this;
op=_552;
sorters=_552.sorters;
sortcol="";
sortdir="ASC";
if(sorters.length>0){
sortcol=sorters[0].property;
sortdir=sorters[0].direction;
}
if(this._cf_actions.bindOnLoad){
result=eval(this.jsfunction);
}else{
var _556=[];
for(i=0;i<this._cf_actions.grid.columns.length;i++){
var _557=this._cf_actions.grid.columns[i];
_556[i]=_557.colName;
}
result="{  totalrows:0, QUERY : { COLUMNS : "+_556+" data :[] }}";
}
me.processResponse(true,_552,"",result,_553,_554);
return null;
},getMethod:function(_558){
return this.actionMethods[_558.action];
},createRequestCallback:function(_559,_55a,_55b,_55c){
var me=this;
return function(_55e,_55f,_560){
me.processResponse(_55f,_55a,_559,_560,_55b,_55c);
};
}},function(){
Ext.data.HttpProxy=this;
});
$G.queryToJson=function(data){
var _562=[];
jsondata=ColdFusion.AjaxProxy.JSON.decode(data);
var cols=jsondata.QUERY.COLUMNS;
var data=jsondata.QUERY.DATA;
var _564="{  totalrows:"+jsondata.TOTALROWCOUNT+", data :[";
for(var i=0;i<data.length;i++){
var _566={};
_564=_564+"{";
for(var j=0;j<cols.length;j++){
if(data[i][j]==null){
data[i][j]="";
}
_566[cols[j]]=data[i][j];
encodedata=ColdFusion.AjaxProxy.JSON.encode(data[i][j]);
_564=_564+cols[j]+":"+encodedata;
if(j!=cols.length-1){
_564=_564+",";
}
}
_564=_564+"}";
if(i!=data.length-1){
_564=_564+",";
}
}
_564=_564+"]}";
return _564;
};
$G.queryToArray=function(data){
var _569=[];
jsondata=ColdFusion.AjaxProxy.JSON.decode(data);
var cols=jsondata.QUERY.COLUMNS;
var data=jsondata.QUERY.DATA;
var _56b=new Array();
for(var i=0;i<data.length;i++){
var _56d=new Array(1);
for(var j=0;j<cols.length;j++){
_56d[j]=data[i][j];
}
_56b[i]=_56d;
}
return _56b;
};
};
cfinitgrid();
