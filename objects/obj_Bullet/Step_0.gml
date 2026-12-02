event_inherited();
if image_speed = 0 { exit; }

//fly towards the player
move_towards_point(  obj_Player.x, obj_Player.y - 10, moveSpd )

image_angle = point_direction( obj_Player.x, obj_Player.y, x, y )




#endregion


x += xspd;
y += yspd;

//die if you touch a wall or get attacked
if place_meeting( x, y, obj_wall ) || place_meeting(x, y, obj_HitBox) { instance_destroy(); }

//hurt the player and die
if place_meeting( x, y, obj_Player ) {   obj_Player.Hp -= Dmg; instance_destroy();  }
