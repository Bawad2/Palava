//initialization
getControls()

//pause
if getPause() and !state = stateHit { getPause();exit; }


//count up the timers
iframes ++;

//MAKE THIS GUY LOOP
move_wrap(true, true, 1)

//restart button
if killButton { game_restart();}

//Hp
if Hp <= 0 { state = stateDead;}

//Taking damage
if place_meeting( x, y, pr_ENEMYS) 
{
	var enemyhurtby = instance_place( x, y, pr_ENEMYS)
	
	getKB = enemyhurtby.KBpwr
	hitDirection = sign(x - enemyhurtby.x)
	if hitDirection == 0 { hitDirection = face; }
	state = stateHit;
	if iframesTimer < iframes
	{
	Hp -= enemyhurtby.Dmg;
	iframesTimer = 0;
	if !instance_exists(obj_hitscreen){	  Hitscreen = instance_create_layer( x, y,self.layer ,obj_hitscreen);}
	show_debug_message("reahced ts atleast")
	}

}


//Check for upgrades
if array_contains( global.CurrentSkills, "CanDash") and !upgradeDash { upgradeDash = 1; }
if array_contains( global.CurrentSkills, "CanAirDash") and !upgradeAirDash { upgradeAirDash = 1; }
if array_contains( global.CurrentSkills, "CanCrouch") and !upgradeCrouch { upgradeCrouch = 1; }
if array_contains( global.CurrentSkills, "CanCrouchWalk") and !upgradeCrouchWalking { upgradeCrouchWalking = 1 };
if array_contains( global.CurrentSkills, "CanAttack") and !upgradeAttack { upgradeAttack = 1 };
if array_contains( global.CurrentSkills, "CanRoll ") and !upgradeRolling { upgradeRolling = 1; }
if array_contains( global.CurrentSkills, "CanDoubleJump" ) and !upgradeDoubleJump { upgradeDoubleJump = 1; jumpMax = 2; }  

state();

