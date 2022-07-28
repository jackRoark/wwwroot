var dimages=new Array();
var dhrefs=new Array('#', 'hardware_supplies.cfm?t=2&commGrp_id=40', 'hardware_supplies.cfm?t=5&itemNumber=20234');
var dalts=new Array('Free shipping on everything!', 'Click for plumbing supplies.', 'Click to order.');
var currentImage=2;
var nImages=2;

function preload(){
    for (i=0; i<nImages; i++){
        dimages[i]=new Image();
        dimages[i].src="images/b_"+(i+1)+".jpg";

    }
}

function transformPicture(filterFunction){
    currentImage++;
    if (currentImage>=nImages){
        currentImage=0;   
    }    
    if (filterFunction==null){
      filterFunction="blendTrans(duration=1.6)"
    }

    var canBeFiltered=false;
    if (document.images.myimg && document.images.myimg.style && document.images.myimg.style.filters){
        target=document.images.myimg;
        canBeFiltered=true;
    }
    if (document.getElementById("myimg")){
        target= document.getElementById("myimg");
        canBeFiltered=true;
    }			
    
    if (dimages[currentImage].complete){
                    
                    //need this try/catch here because was throwing "DLL failed  to initialize" error on d1 
                    try{
                        // SET, APPLY, PLAY FILTER
                        if (canBeFiltered){
                            target.style.filter=filterFunction;
                            if (target.filters && target.filters[0]){
                                target.filters[0].Apply();
                                target.filters[0].Play();
                            }
                        }
                    }catch(e){
                                      
                    }

    
    
    
    // SWAP IMAGE
    document.images.myimg.src              = dimages[currentImage].src;
    document.images.myimg.alt              = dalts[currentImage];
    document.getElementById("myhref").href = dhrefs[currentImage];
    }
    mytimeout = setTimeout('transformPicture()',5000);
}

var mytimeout;

