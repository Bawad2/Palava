//initialization
getControls()

//count up the timers
iframes ++;

//MAKE THIS GUY LOOP
move_wrap(true, true, 1)

//restart button
if killButton { game_restart();}

//Hp
if Hp <= 0 { state = stateDead;}

//Taking damage
if place_meeting( x, y, pr_ENEMYS) and !(stateHit()  or stateDash())
{
	var enemyhurtby = instance_place( x, y, pr_ENEMYS)
	
	getKB = enemyhurtby.KBpwr
	state = stateHit;
	if iframesTimer < iframes
	{
	Hp -= enemyhurtby.Dmg;
	iframesTimer = 0;
	if !instance_exists(obj_hitscreen){	instance_create_layer( x, y,self.layer ,obj_hitscreen);}
	}

}


//Check for upgrades
if array_contains( global.CurrentSkills, "CanDash") and !upgradeDash { upgradeDash = 1; }



state();

