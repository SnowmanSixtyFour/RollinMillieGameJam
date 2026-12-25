if (presents_under_tree > 0)
{
	visible = true;
	
	if (presents_under_tree >= most_presents)
	{
		sprite_index = spr_tree_presents;
	}

	else if (presents_under_tree >= half_presents)
	{
		sprite_index = spr_tree_presents_half;
	}

	else if (presents_under_tree >= quarter_presents)
	{
		sprite_index = spr_tree_presents_quarter;
	}
}
else
{
	visible = false;
}