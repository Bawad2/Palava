if Hp <= 0 { instance_destroy(); }


//hurt the player and die
if place_meeting( x, y, obj_Player ) {   obj_Player.Hp -= Dmg;   }
