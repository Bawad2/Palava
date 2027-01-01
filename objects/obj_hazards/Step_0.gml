if place_meeting( x, y, obj_Player)
{
	with(obj_Player)
	{
		Hp -= other.Dmg;
		x = obj_LastStandingSpot.x;
		y = obj_LastStandingSpot.y;
	}

}