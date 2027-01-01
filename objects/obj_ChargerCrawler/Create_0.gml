// Inherit the parent event
event_inherited();

//speed
xspd = 1;
yspd = 0;
face = image_xscale;

//Movement limites
Xlimit  = 100;
Xstart  = 0;
Xwent   = 0;

//eyesight

SightRange = 50;
SeenSoFar  = 0;

//recover stuff
recoverTime = 100;
recoverTimer = 1000;



//state machine
state = stateRoam;

stateRoam = function stateRoam()
{
	//fix the state based variables
	stateName = "stateROAM"

if xspd > 1 { xspd = 1 }

//turn around when you reach the limits
 if Xwent == Xlimit { Xstart = 0; face *= -1; Xwent = 0; xspd = 1; };
 if Xstart == 0 { Xstart = x };
 if Xstart != 0 {  Xwent =  abs(Xstart - x); }

 //change image scale based on face
 image_xscale = face;
 

//Check for the player 
 while SeenSoFar <= SightRange
 {
	if place_meeting( x + SeenSoFar*face, y, obj_Player ) { state = stateCharge; }
	SeenSoFar += 1
 };
 
 SeenSoFar = 0;

//X collisons
 var _subPixel = .5;
 if place_meeting( x + xspd, y, obj_wall)
	{
	
	//scoot up to the wall
		var _pixelCheck = _subPixel * sign(xspd);
		
		
		//while !place_meeting( x + _pixelCheck, y, obj_wall)  {	x += _pixelCheck;  }
			
		//
		x -= 3*face;
		face = -face;
		Xstart = x;		
	} else 
	{  
	//Move everyframe 
	 x += xspd*face;  
	}




}
stateCharge = function stateCharge()
{
	
	//fix the state based variables
	stateName = "stateCHARGING"
//Charge towards the player
xspd = 3;
	
	
//X collisons
 var _subPixel = .5;
 if place_meeting( x + xspd, y, obj_wall)
	{			

		//Change to the boop state
		state = stateBoop;
		
	}

//change the state back if you touch the player
if place_meeting( x, y, obj_Player) { state = stateRecover; }

//move
x += xspd * face

}
stateRecover = function stateRecover()
{
	
//fix the state based variables
stateName = "stateRecover"

//start the state
if recoverTimer >= 999 
{ 
	recoverTimer = recoverTime;
	sprite_index = spr_ChargingCrawlerRecover;
}

//count down timer
recoverTimer --;

//end the state
if recoverTimer <= 0 { state = stateRoam; recoverTimer = 1000; sprite_index = spr_ChargingCrawler  }
}
stateBoop  = function stateBoop()
{
	//fix the state based variables
	stateName = "stateBoop"
	
	if sprite_index != spr_ChargingCrawler_boop { sprite_index = spr_ChargingCrawler_boop }
	
	x -= (xspd/image_number) * face ;
	
	if event_type == ev_animation_end { state = stateRoam; sprite_index = spr_ChargingCrawler;  }
	
}