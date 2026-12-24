// Move Player

var horiz_move = keyboard_check(global.keybinds.right) - keyboard_check(global.keybinds.left);
var vert_move = keyboard_check(global.keybinds.down) - keyboard_check(global.keybinds.up);

var collisions =
[
	// Tilemaps
	collision_tilemap,
	
	// Objects
	obj_christmas_tree
];

// Run
if (keyboard_check(global.keybinds.run))
{
	move_speed = run_speed;
	anim_speed = run_anim_speed;
}
else
{
	move_speed = walk_speed;
	anim_speed = walk_anim_speed;
}

// If can move
if (!grabbed_present)
{
	move_and_collide(
		horiz_move * move_speed,
		vert_move * move_speed,
		collisions,
		undefined,
		undefined,
		undefined,
		move_speed,
		move_speed
	);
}

// Animate Player

// Grabbed Present
if (grabbed_present)
{
	set_sprite(spr_millie_collect);
}

// Movement
else
{
	if (horiz_move != 0 or vert_move != 0)
	{
		// Up
		if (vert_move < 0)
		{
			if (horiz_move != 0) set_sprite(spr_millie_walk_uphoriz);
			else set_sprite(spr_millie_walk_up);
		}
	
		// Down
		else if (vert_move > 0)
		{
			if (horiz_move != 0) set_sprite(spr_millie_walk_downhoriz);
			else set_sprite(spr_millie_walk_down);
		}
	
		// Horizontal
		else if (horiz_move != 0) set_sprite(spr_millie_walk_horiz);
	
		// Mirror Sprite
		if (horiz_move > 0) x_scale = -1; // Right
		else x_scale = 1; // Left or Vertical
	}

	else
	{
		if (sprite_index == spr_millie_walk_up) set_sprite(spr_millie_up);
		else if (sprite_index == spr_millie_walk_uphoriz) set_sprite(spr_millie_uphoriz);
		else if (sprite_index == spr_millie_walk_horiz) set_sprite(spr_millie_horiz);
		else if (sprite_index == spr_millie_walk_downhoriz) set_sprite(spr_millie_downhoriz);
		else if (sprite_index == spr_millie_walk_down) set_sprite(spr_millie_down); 
	}
}

// Camera Movement

if (follow_player)
{
	var new_cam_x = x - (global.virtual.width / 2);
	var new_cam_y = y - (global.virtual.height / 2);
	
	// Prevent camera from leaving room
	new_cam_x = clamp(new_cam_x, 0, room_width - global.virtual.width);
	new_cam_y = clamp(new_cam_y, 0, room_height - global.virtual.height);
	
	camera_set_view_pos(player_camera, new_cam_x, new_cam_y);
}

// While Grabbed Present
if (grabbed_present)
{
	grabbed_present_timer++;
	
	if (grabbed_present_timer >= grabbed_present_max_time)
	{
		// Leave grabbed state
		grabbed_present = false;
		grabbed_present_timer = 0;
		
		// Revert to regular sprite
		set_sprite(spr_millie_down);
	}
}

// Collect Items

if (place_meeting(x, y, obj_item_present))
{
	global.presents++;
	
	grabbed_present = true;
}