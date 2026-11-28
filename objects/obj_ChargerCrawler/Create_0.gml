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


//state machine
state = stateRoam;

stateRoam = function stateRoam()
{


//turn around when you reach the limits
 if Xstart == 0 { Xstart = x };
 if Xstart != 0 {  Xwent =  abs(Xstart - x); }
 if Xwent == Xlimit { Xstart = 0; face *= -1; Xwent = 0 };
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
		
		//check for slopes
		if !place_meeting( x + xspd, y - abs(xspd)*2 - 3, obj_wall)
		{
			setOnGround()
			while place_meeting( x + xspd, y , obj_wall) {  y -= _subPixel; }
		} 
		//regular collison if no slop but first celling
		
		else
		{
			//celling check
			if !place_meeting(x + xspd, y + abs(yspd) + 2, obj_wall) 
			{
				while place_meeting( x + xspd, y , obj_wall) { y += 1; }
			} 
		//normal
		else {
			
		//scoot up to the wall
		var _pixelCheck = _subPixel * sign(xspd);
		
		
		while !place_meeting( x + _pixelCheck, y, obj_wall)  {	x += _pixelCheck;  }
			
		//STOP
		Xstart = 0;
		xspd = 0;
		Xwent = Xlimit;
			}
		}
	}


 //Move everyframe 
 x += xspd*face;

}
stateCharge = function stateCharge()
{
//Charge towards the player
xspd = 3;
	
	
//X collisons
 var _subPixel = .5;
 if place_meeting( x + xspd or x + xspd/2, y, obj_wall)
	{
		
		//check for slopes
		if !place_meeting( x + xspd, y - abs(xspd)*2 - 3, obj_wall)
		{
			setOnGround()
			while place_meeting( x + xspd, y , obj_wall) {  y -= _subPixel; }
		} 
		//regular collison if no slop but first celling
		
		else
		{
			//celling check
			if !place_meeting(x + xspd, y + abs(yspd) + 2, obj_wall) 
			{
				while place_meeting( x + xspd, y , obj_wall) { y += 1; }
			} 
		//normal
		else {
			
		//scoot up to the wall
		var _pixelCheck = _subPixel * sign(xspd);
		
		
		while !place_meeting( x + _pixelCheck, y, obj_wall)  {	x += _pixelCheck;  }
			
		//Change back to last state and stop
		xspd  =  0;
		Xwent = Xlimit;
		state = stateRoam;
			}
		}
	}

//move
x += xspd * face

}
