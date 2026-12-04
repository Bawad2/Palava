//custom function
function setOnGround( _val = true) 
{
	if (_val = true)
	{
		onGround = true
		CoyoteHangTimer = CoyoteHangFrames;
	} else
	{
		onGround = false;
		CoyoteHangTimer = 0;
	}
	
			
}

conSetup();

//Health stuff
HpMax = 10;
Hp = HpMax;
iframes = 30;
iframesTimer = 0;
Invincible = false;
loopedTheAnimation = 0

//spites
#region
MaskSprite = spr_Playeridle;
sIdle = spr_Playeridle;
sRunning = spr_PlayerRun;
sWalk = spr_PlayerWalk;
sJumping = spr_PlayerJump;
#endregion

//movement
#region
face = 1;
moveDir = 0;
runtype = 0;
moveSpd[0] = 2;
moveSpd[1] = 5;
xspd = 0;
yspd = 0;

//Dash
Dashed = 0;
DashPwr = 20;


#endregion

//jumping
#region
grav = .775
termVel = 50;
jspd = -6.15;
jumpMax = 1;
jumpCount = 0;
jumpHoldTimer = 0;
jumpHoldFrames[0] = 10;
jumpHoldFrames[1] = 5;
onGround = false;

//coyote time
//hang time
CoyoteHangFrames = 2;
CoyoteHangTimer = 0;

//jumptime
CoyoteJumpFrames = 15;
CoyoteJumpTimer = 0;
#endregion


//Shop stuff
Coins = global.Coins

//attack

hitBox = noone;

//Got hit
getKB = 0;
Hitscreen = 0;
hitDirection = 0;

//Upgrades
global.CurrentSkills[0] = "";


upgradeDash = 0;
upgradeAirDash = 0;
upgradeDoubleJump = 0;
upgradeCrouch = 0;
upgradeAttack = 0;
upgradeRolling = 0;
upgradeCrouchWalking = 0; 

//STATES
previousState = stateFree();

stateFree = function stateFree()
{
	getControls();
	
	//Change states
	if (keyboard_check_pressed(vk_shift) or gamepad_button_check_pressed(0, gp_shoulderrb)) and upgradeDash { if !upgradeAirDash { if onGround { state = stateDash;} } else { state = stateDash; } ; }
	if ctrl and upgradeCrouch  { state = stateCrouch;  previousState = stateFree;};
	if keyboard_check_pressed(ord("X")) and upgradeAttack { state = stateAttack; }

//turn of the gameover screen if its still on
if layer_get_visible("GameOverScreen") {  layer_set_visible( "GameOverScreen" , false );}
	
	
	//X movement
#region
	//Direction
	moveDir = rightKey - leftKey;
	if moveDir == 0 { moveDir = GPleftH }
	//get face
	if moveDir != 0 { face = moveDir}
	//run if runkey

	
	//run when dash has ended
	if shiftkey  { runtype = 1; } else { runtype = 0; }
	
	//get xspd
	
	xspd = moveDir * moveSpd[runtype]; 
	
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
		xspd = 0;
			}
		}
	}

//go down slopes
if yspd >= 0 and !place_meeting( x + xspd, y + 1, obj_wall) and place_meeting( x + xspd, y + abs(xspd) + 1, obj_wall)
{
	while !place_meeting( x + xspd, y + 1, obj_wall) { y += 1; }
}



#endregion
//Y movement
#region
	//grav
	if CoyoteHangTimer > 0
	{
		CoyoteHangTimer --;
	} else {
	yspd += grav;
	setOnGround( false )
	}
	//reset jump variables
	if onGround 
	{
		jumpCount = 0; 
		jumpHoldTimer = 0;
		CoyoteJumpTimer = CoyoteJumpFrames;
	} else { 
		
		CoyoteJumpTimer--;
		if jumpCount == 0 and CoyoteJumpTimer <= 0 { jumpCount = 1; }  
		
		}
	
	
	//initaite the Jump
	if jkeybufferd and jumpCount < jumpMax
	{	
		//reset buffer
		jkeybufferd = 0;
		jkeybuffertimer = 0;
		
		//increse the number of jumps performed
		jumpCount ++;
		
		
		//jump
		jumpHoldTimer = jumpHoldFrames[jumpCount - 1];
		
		//your ahh is not on the ground
		setOnGround(false)
	}
	
	if !jumpKey { jumpHoldTimer = 0; }
	
	//jump if the holdtimer is running
	if jumpHoldTimer > 0
	{
		yspd = jspd
		jumpHoldTimer --;
	} 
	
	
	//quickfall
	
	if downKey { yspd += 1; }
	
	
	//Y collison
	if yspd > termVel {  yspd = termVel;}
	
	if place_meeting( x, y + yspd, obj_wall)
	{
		
	//scoot up to the wall
		var _pixelCheck = _subPixel * sign(yspd);
		
		while !place_meeting( x , y + _pixelCheck, obj_wall)
		{
			y += _pixelCheck;	
		}
		
		yspd = 0;
		jumpHoldTimer = 0;
		
	}
	
	//set if im on the ground
	
	if yspd >= 0 and ( place_meeting( x, y + 1, obj_wall) or place_meeting( x + 2, y + 1, obj_wall) ) { setOnGround() }


#endregion

//sprite updating

#region



if abs(xspd) > 0  { sprite_index = sWalk;  } else { sprite_index = sIdle;  };
if abs(xspd) >= moveSpd[1] { sprite_index = sRunning; }
if !onGround { sprite_index = sJumping } 

//set collisons
	mask_index = MaskSprite;
#endregion

//MOVE
x += xspd;
y += yspd;
}
stateDash = function stateDash() 
{

if Dashed == 0 { sprite_index = spr_PlayerDashLaunch; state = stateAnimating; previousState = stateDash; }	
	
//get face
xspd += 3*face
Dashed += 3


//collisons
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
		xspd = 0;
			}
		} Dashed = DashPwr;
	}
	
	
	x += xspd;
	
	if Dashed >= DashPwr { state = stateFree; Dashed = 0  }
	
	if state = stateDash { return true } else { return false }  

}
stateRoll = function stateRoll() 
{

 mask_index = spr_PlayerCrouch;
if Dashed == 0 { sprite_index = spr_PlayerDashLaunch; state = stateAnimating; previousState = stateRoll; }	
	
//get face
xspd += 3*face
Dashed += 3


//collisons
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
		xspd = 0;
			}
		} Dashed = DashPwr;
	}
	
	
	x += xspd;
	
	if Dashed >= DashPwr { state = stateCrouch; Dashed = 0  }

}
stateCrouch = function stateCrouch()
{

	getControls();
	
	
	
	if !ctrl and place_empty( x, y - sprite_width, obj_wall ) { state = stateFree;  }

	
//sprite updating

#region


//set sprite to crouch instead of idle
if abs(xspd) > 0  { sprite_index = spr_PlayerCrouch;  } else { sprite_index = spr_PlayerCrouch;  };
if !onGround { sprite_index = sJumping } 


#endregion

//don walk if you cant walk
if !upgradeCrouchWalking { exit; }
//set collisons
	mask_index = spr_PlayerCrouch;
	
	//Plan is to add rolling
	if (keyboard_check_pressed(vk_shift) or gamepad_button_check_pressed(0, gp_shoulderrb)) and onGround { state = stateRoll; }

	//X movement
#region
	//Direction
	moveDir = rightKey - leftKey;
	if moveDir == 0 { moveDir = GPleftH }
	//get face
	if moveDir != 0 { face = moveDir}

	
	//get xspd
	
	xspd = moveDir * moveSpd[runtype]; 
	
	//X collisons
	var _subPixel = .5;
	if place_meeting( x + xspd, y , obj_wall) 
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
		xspd = 0;
			}
		}
	}

//go down slopes
if yspd >= 0 and !place_meeting( x + xspd, y + 1, obj_wall) and place_meeting( x + xspd, y + abs(xspd) + 1, obj_wall)
{
	while !place_meeting( x + xspd, y + 1, obj_wall) { y += 1; }
}



#endregion
//Y movement
#region
	//grav
	if CoyoteHangTimer > 0
	{
		CoyoteHangTimer --;
	} else {
	yspd += grav;
	setOnGround( false )
	}
	//reset jump variables
	if onGround 
	{
		jumpCount = 0; 
		jumpHoldTimer = 0;
		CoyoteJumpTimer = CoyoteJumpFrames;
	} else { 
		
		CoyoteJumpTimer--;
		if jumpCount == 0 and CoyoteJumpTimer <= 0 { jumpCount = 1; }  
		
		}
	
	
	//initaite the Jump
	if jkeybufferd and jumpCount < jumpMax
	{	
		//reset buffer
		jkeybufferd = 0;
		jkeybuffertimer = 0;
		
		//increse the number of jumps performed
		jumpCount ++;
		
		
		//jump
		jumpHoldTimer = jumpHoldFrames[jumpCount - 1];
		
		//your ahh is not on the ground
		setOnGround(false)
	}
	
	if !jumpKey { jumpHoldTimer = 0; }
	
	//jump if the holdtimer is running
	if jumpHoldTimer > 0
	{
		yspd = jspd
		jumpHoldTimer --;
	} 
	
	
	//quickfall
	
	if downKey { yspd += 1; }
	
	
	//Y collison
	if yspd > termVel {  yspd = termVel;}
	
	if place_meeting( x, y + yspd, obj_wall)
	{
		
	//scoot up to the wall
		var _pixelCheck = _subPixel * sign(yspd);
		
		while !place_meeting( x , y + _pixelCheck, obj_wall)
		{
			y += _pixelCheck;	
		}
		
		yspd = 0;
		jumpHoldTimer = 0;
		
	}
	
	//set if im on the ground
	
	if yspd >= 0 and ( place_meeting( x, y + 1, obj_wall) or place_meeting( x + 2, y + 1, obj_wall) ) { setOnGround() }


#endregion


//MOVE
x += xspd;
y += yspd;



}
stateAttack = function stateAttack()
{
	//first frame stuff
	if sprite_index != spr_PlayerAttack1
	{
	sprite_index = spr_PlayerAttack1;
	image_index = 0;
	//ds_list_clear(HitByAttack);
	hitBox = instance_create_layer( x , y, self.layer, obj_HitBox);
	}

with (hitBox)	
{
//change the direction of where the hitbox spawns	
image_xscale =  other.face;


//check for hits
sprite_index = spr_PlayerAttack1HB;
var HitByAttackFrame = ds_list_create();
var hits = instance_place_list(x, y, pr_ENEMYS, HitByAttackFrame, false);

if hits > 0 
{
	for( var i = 0; i < hits; i ++ )
	{
		//if enemy not hit yet
		var hitID = HitByAttackFrame[|i];
		if ds_list_find_index(HitByAttack, hitID) == -1 
		{ ds_list_add( HitByAttack, hitID ) 
		with ( hitID )
		{
		{
			Hp -= 1; 
		}
		}
		}
	}
}
}
if animation_end() { state = stateFree; sprite_index = sIdle; instance_destroy(hitBox); } 


}
stateDead = function stateDead()
{
	//turn on the gameover screen
	layer_set_visible( "GameOverScreen" , true)
	
	//make the player invisible
	image_alpha = 0;
	
	//if hp back to max then go back to free state
	if Hp >= HpMax { state = stateFree; image_alpha  = 1; }
}
stateHit  = function stateHit()
{	
	if !instance_exists(obj_hitscreen)  { state = stateRecover;  getKB = 0;};   
	if !sprite_index = spr_PlayerKB  { sprite_index = spr_PlayerKB; };
	//hit harder if your sprinting
	if shiftkey { getKB += 4 }
	
	
	var KBackedSofar = 0;
	if KBackedSofar <= getKB { x += (getKB/10)*hitDirection; KBackedSofar += 1; } else { KBackedSofar = 0 }

	
}
stateRecover = function stateRecover()
{
	//Change the sprite and become invinsible
	if sprite_index != spr_PlayerRecover { sprite_index = spr_PlayerRecover; Invincible = true }
	
	//check how many times the animation has looped

	if animation_end() {   loopedTheAnimation += 1; show_debug_message(string(loopedTheAnimation))  }
	
	//Change back when you recover
	if loopedTheAnimation >= 3 {  Invincible = false;state = stateFree; loopedTheAnimation = 0; }
	
	
}
statePlayingAnimation = function stateAnimating()
{
if (image_index >= image_number - sprite_get_speed(sprite_index) / game_get_speed(gamespeed_fps)) {
    state = previousState;
}
}




state = stateFree;

