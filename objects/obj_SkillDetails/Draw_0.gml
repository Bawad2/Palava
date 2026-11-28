if sprite { draw_self(); }

draw_set_font(Fnt_Pixel);

if Text 
{ 
	draw_set_halign(fa_center);
	draw_set_valign(fa_left);
	var text = layer_text_create(self.layer, x, y, Fnt_Pixel ,detailText);
	if TextChanged { layer_text_destroy(text);TextChanged = 0; }
	layer_text_framew( text, 375)
	layer_text_wrapmode(text, textwrap_default)
	layer_text_wrap(text, true)
	

}

