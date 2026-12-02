
function conSetup(){
	
	buffertime = 3;
	
	jkeybufferd = 0;
	jkeybuffertimer = 0;
}

function getControls(){
	//figure out right or left from controller axis inputs
	gamepad_set_axis_deadzone(0, 1)
	GPleftH = gamepad_axis_value(0, gp_axislh);
	GPleftV = gamepad_axis_value(0, gp_axislv);
	//directional inputs
	rightKey		= keyboard_check(vk_right) + keyboard_check(ord("D")) + gamepad_button_check( 0, gp_padr ) ;
	rightKey		= clamp( rightKey, 0, 1);
	leftKey			= keyboard_check(vk_left) + keyboard_check(ord("A")) +  gamepad_button_check( 0, gp_padl );
	leftKey			= clamp( leftKey, 0, 1);
	upKey			= keyboard_check(vk_up) + keyboard_check(ord("W")) + gamepad_button_check( 0, gp_padu );
	upKey			= clamp(upKey, 0, 1);
	downKey			= keyboard_check(vk_down) + keyboard_check(ord("S")) + gamepad_button_check( 0, gp_padd );
	downKey			= clamp( downKey, 0, 1);
	shiftkey		= keyboard_check(vk_shift) +  gamepad_button_check( 0, gp_shoulderrb );
	shiftkey		= clamp( shiftkey, 0, 1);
	ctrl			= keyboard_check(vk_control);
	debugKey		= keyboard_check_pressed(vk_f3);
	//Action inputs
	jumpKey			= keyboard_check(vk_space) + keyboard_check(ord("W")) + gamepad_button_check( 0, gp_face1 )
	jumpKeyPressed  = keyboard_check_pressed(vk_space) + keyboard_check_pressed(ord("W")) + gamepad_button_check_pressed( 0, gp_face1)
	mb1				= mouse_check_button_released(mb_right);
	mb2				= mouse_check_button_released(mb_left);
	mbM				= mouse_check_button_released(mb_middle);
	anyKey			= keyboard_check(vk_anykey) || mouse_check_button_released(mb_any);
	killButton		= keyboard_check_pressed( vk_delete ) || gamepad_button_check_released( 0 , gp_start )
	//key buffering
	if jumpKeyPressed		{ jkeybuffertimer = buffertime; };
	if jkeybuffertimer > 0	{ jkeybufferd = 1; jkeybuffertimer--;  } else { jkeybufferd = 0; }
}

function animation_end()
{
/// @description animation_end(sprite_index,image_index, rate)
/// @param {real} <sprite_index> The index of the sprite being animated
/// @param {real} <image_index> The current frame value
/// @param {real} <rate> -See Below-
///     The rate of change in frames per step if not
///     using built in image_index/image_speed.  
///     Don't use if you don't think you need this.  You probably don't.
 
//returns true if the animation will loop this step.

 
var _sprite=sprite_index;
var _image=image_index;
if(argument_count > 0)   _sprite=argument[0];
if(argument_count > 1)  _image=argument[1];
var _type=sprite_get_speed_type(sprite_index);
var _spd=sprite_get_speed(sprite_index)*image_speed;
if(_type == spritespeed_framespersecond)
_spd = _spd/fps;
if(argument_count > 2) _spd=argument[2];
return _image+_spd >= sprite_get_number(_sprite);
}

function getPause()
{
	if instance_exists(obj_hitscreen)
	{
		image_speed = 0;
		return true;
	} else { image_speed = 1; return false; }
	
			
}