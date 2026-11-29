if sprite { draw_self(); }

draw_set_font(Fnt_Pixel);

if Text 
{	
	if TextChanged { layer_text_destroy(textWritten);; }
	if TextChanged
	{
	draw_set_halign(fa_center);
	draw_set_valign(fa_left);
	textWritten = layer_text_create(self.layer, x, y, Fnt_Pixel ,detailText);
	layer_text_framew( textWritten, 375)
	layer_text_wrapmode(textWritten, textwrap_default)
	layer_text_wrap(textWritten, true)
	TextChanged = 0;
	}

}

