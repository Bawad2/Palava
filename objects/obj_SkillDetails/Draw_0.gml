if sprite { draw_self(); }

draw_set_font(Fnt_Pixel);

if Text 
{ 
	// Get the calculated bounds of your Flex Panel node
	var _pos = flexpanel_node_layout_get_position( SpriteTEXT , false);

	// -1 uses default line spacing; _pos.width forces text to wrap at the panel's edge
	draw_text_ext(_pos.left, _pos.top, my_text, -1, _pos.width);

	
	draw_text_transformed( x, y, detailText, scale, scale, image_angle) 
}

