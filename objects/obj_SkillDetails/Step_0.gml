//Things to do when you are a text


if Text and instance_exists(global.selectedSkill)
{	
	if detailText != global.selectedSkill.skillDetail 
	{  
		detailText = global.selectedSkill.skillDetail;
		TextChanged = 1;
	}

}
if sprite and instance_exists(global.selectedSkill)
{
	detailSprite = global.selectedSkill.spriteHD
	sprite_index = detailSprite;
}

