// After Image

// After Image
afterimage_timer++;
if (afterimage_timer >= time_until_next_afterimage)
{
	afterimage_timer = 0;
	
	if (afterimage_visible) instance_create_depth(x, y, (depth + 1), obj_player_afterimage);
}

// Move Player

if (global.mobile)
{
	if (instance_exists(obj_mobile_gui) && obj_mobile_gui.using)
	{
		var input = obj_mobile_gui.get_input();
		var radius = 0.5;
		
		if (input.x > radius) horiz_move = 1;
		else if (input.x < -radius) horiz_move = -1;
		else horiz_move = 0;
		
		if (input.y > radius) vert_move = 1;
		else if (input.y < -radius) vert_move = -1;
		else vert_move = 0;
	}
	else
	{
		horiz_move = 0;
		vert_move = 0;
	}
}
else
{
	horiz_move = keyboard_check(global.keybinds.right) - keyboard_check(global.keybinds.left);
	vert_move = keyboard_check(global.keybinds.down) - keyboard_check(global.keybinds.up);
}

var collisions =
[
	// Tilemaps
	collision_tilemap,
	
	// Objects
	obj_tree,
	obj_enemy_snowman
];

// Run
if (global.stamina > 0)
{
	if (horiz_move != 0 or vert_move != 0)
	{
		if (keyboard_check(global.keybinds.run))
		{
			afterimage_visible = true;
			
			set_running();
			deplete_stamina();
		}
		else
		{
			afterimage_visible = false;
			
			set_walking();
		}
	}
	else
	{
		afterimage_visible = false;
	}
}
else
{
	afterimage_visible = false;
	
	set_walking();
}

// Recover stamina if not moving
if (!(horiz_move != 0 or vert_move != 0))
{
	recover_stamina();
}

// If can move
if (!grabbed_present)
{
	if (!global.mobile)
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
	else
	{
		move_and_collide(
		horiz_move * mobile_move_speed,
		vert_move * mobile_move_speed,
		collisions,
		undefined,
		undefined,
		undefined,
		mobile_move_speed,
		mobile_move_speed
		);
	}
}

// Grabbed Present
else
{
	max_out_stamina()
}

// Animate Player

// Grabbed Present
if (grabbed_present)
{
	afterimage_visible = false;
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

// Present
if (place_meeting(x, y, obj_item_present))
{
	global.presents++;
	add_to_score(global.present_score);
	
	grabbed_present = true;
}

// Coin
if (place_meeting(x, y, obj_item_coin))
{
	add_to_score(global.coin_score);
	
	buff_stamina();
}

// Touch Objects

// Spring
if (place_meeting(x, y, obj_spring))
{
	var spring = instance_nearest(x, y, obj_spring);
	
	// Set destination
	target_x = spring.goal_x;
	target_y = spring.goal_y;
	
	spring.timer = 0;
	spring.springing = true; // Animate spring
	
	if (!bouncing)
	{
		audio_play_sound(sfx_spring, 1, false);
		
		bounce_speed = 8;
		bouncing = true;
	}
}

if (bouncing)
{
	if (point_distance(x, y, target_x, target_y) > bounce_speed)
	{
		move_towards_point(target_x, target_y, bounce_speed);
	}
	else
	{
		bounce_speed = 0;
		speed = 0;
		
		bouncing = false;
		
		x = target_x;
		y = target_y;
	}
}

// Exit Door
if (place_meeting(x, y, obj_exit_door))
{
	if (room != secret_room)
	{
		room_goto(secret_room);
	}
}

// Side Profile
if (place_meeting(x, y, obj_sideprofile))
{
	die();
}

// Christmas Tree Presents
if (place_meeting(x, y, obj_tree_presents))
{
	if (global.presents > 0 && !grabbed_present)
	{
		grabbed_present = true;
		
		global.presents--;
		obj_tree_presents.presents_under_tree++;
		
		audio_play_sound(sfx_place_present, 1, false);
		
		// End Level
		if (obj_tree_presents.presents_under_tree >= obj_level_manager.max_presents)
		{
			finish_level();
		}
	}
}

if (place_meeting(x, y, obj_snowball))
{
	hit = true;
}

if (hit)
{
	global.hit_at_all = true;
	
	flicker_timer++;
	flicker_done_timer++;
	
	if (flicker_timer >= time_to_flicker_for)
	{
		if (visible) visible = false;
		else visible = true;
		
		flicker_timer = 0;
	}
	
	if (flicker_done_timer >= time_until_flicker_done)
	{
		hit = false;
		
		visible = true;
		
		flicker_timer = 0;
		flicker_done_timer = 0;
	}
}