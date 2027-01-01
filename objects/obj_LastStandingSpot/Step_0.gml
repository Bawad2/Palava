//show yourself only when debugging
if global.Debuging { image_alpha = 1; } else { image_alpha = 0; };

with(obj_Player)
{
 if place_meeting( x, y + 2, obj_wall)
 {
	other.x = x;
	other.y = y;
 }

}