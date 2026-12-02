//Change details and sprite based on which skill you are
global.selectedSkill = self;
SkillName = skillIndex;

switch( skillIndex)
{
	//MOCKUP
	case "MOCKUP":
	sprite = spr_Skill;
	spriteHD = spr_SkillHD;
	skillDetail = " this is MOCK UP and you get absolutly nothing by buying it.( so far ig maybe I'll add a achivemnet later or smthing)"
	price = 1;
	
	break;
	
	case "REDSKILL" :
	sprite_index = spr_SkillRED;
	spriteHD = spr_SkillHD2;
	skillDetail = " IM RED"
	price = 2;
	break;
	
	case "CanDash" :
	skillDetail = "YOU WILL BE ABLE TO DASH ON THE GROUND"
	price = 0;
	break;
	
	case "CanAirDash" :
	skillDetail = "YOU WILL BE ABLE TO DASH ON THE AIR"
	price = 0;
	break;
	
	case "CanCrouch" :
	skillDetail = "YOU WILL BE ABLE CROUCH"
	price = 0;
	break;
	
	case "CanCrouchWalk" :
	skillDetail = "YOU WILL BE ABLE TO WALK EVEN WHEN YOU CROUCH"
	price = 0;
	break;
	
	case "CanAttack" :
	skillDetail = "YOU WILL BE ABLE ATTACK!!"
	price = 0;
	break;
	
	case "CanRoll" :
	skillDetail = "YOU WILL BE ABLE ROLL ON THE GROUND"
	price = 0;
	break;

	case "CanDoubleJump" :
	skillDetail = "YOU WILL BE ABLE Jump Twice"
	price = 0;
	break;
}