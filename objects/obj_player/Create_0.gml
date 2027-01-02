// Set Variables

horiz_move = 0;
vert_move = 0;

mobile_running = false;

walk_speed = 1;
run_speed = 2;
walk_anim_speed = 9;
run_anim_speed = 13;

move_speed = walk_speed;
anim_speed = walk_anim_speed;

bounce_speed = 8;
bouncing = false;
target_x = 0;
target_y = 0;

flicker_timer = 0;
flicker_done_timer = 0;
time_to_flicker_for = 8;
time_until_flicker_done = 30;
hit = false;

stamina_to_remove = 0.5; // Stamina to lose while sprinting
stamina_to_replenish = 0.35; // Stamina recovery while not moving
stamina_buff = 7; // Stamina to add when grabbing coin

global.stamina = global.max_stamina;
global.hit_at_all = false;

secret_room = rm_lvl_test;

mobile_move_speed = walk_speed;

afterimage_visible = false;
afterimage_timer = 0;
time_until_next_afterimage = 5;

// Sprite Variables
x_scale = 1;
depth = -10;

// Hard Mode
if (global.hard_mode)
{
	if (global.has_rank)
	{
		instance_create_depth(x + 100, y - 150, depth - 1, obj_sideprofile);
	}
}

// Camera

player_viewport = 0;

player_camera = camera_create_view(
	0,
	0,
	global.virtual.width,
	global.virtual.height,
	0,
	noone
);

follow_player = true;

// Animations

grabbed_present = false;
present_y = -20;

grabbed_present_timer = 0;
grabbed_present_max_time = 30; // How long to hold up present

// Room Properties
view_visible[player_viewport] = true;

view_camera[player_viewport] = player_camera;

view_enabled = true;

collision_tilemap = layer_tilemap_get_id("Tiles_Col");

// Rooms

function finish_level()
{
	global.final_time = obj_gui_level.timer_display;
	
	var rank = "F";
	
	var time = obj_level_manager.level_time;
	var best_time = obj_level_manager.best_time;
	
	// In the game jam, ranks are not dependant on score
	// Simply dont get hit, and beat the best time
	
	// Player passed best time
	if (time <= best_time)
	{
		// If player was not hit
		if (!global.hit_at_all)
		{
			// S Rank
			if (!global.hard_mode)
			{
				rank = "S";
			}
			
			// S+ Rank (Hard)
			else
			{
				rank = "S+";
			}
		}
		
		// If player was hit
		else
		{
			// Lock out of S rank
			rank = "A";
		}
	}
	// Player is under best time (ranks A-F)
	else if (time <= (best_time * 2))
	{
		rank = "A";
	}
	else if (time <= (best_time * 2.5))
	{
		rank = "B";
	}
	else if (time <= (best_time * 3))
	{
		rank = "C";
	}
	else if (time <= (best_time * 4))
	{
		rank = "D";
	}
	else
	{
		rank = "F";
	}
	
	global.final_rank = rank;
	room_goto(rm_win_screen);
}

function die()
{
	// ng_unlockmedal(MEDAL);
	
	audio_stop_all();
	room_goto(rm_title);
}

// Animations

function set_sprite(sprite_name)
{
	sprite_index = sprite_name;
	sprite_set_speed(sprite_index, anim_speed, spritespeed_framespersecond);
}

// Movement

function set_walking()
{
	move_speed = walk_speed;
	anim_speed = walk_anim_speed;
}

function set_running()
{
	move_speed = run_speed;
	anim_speed = run_anim_speed;
}

// Stamina

function max_out_stamina()
{
	global.stamina = global.max_stamina;
}

function deplete_stamina()
{
	new_stamina = global.stamina - stamina_to_remove;
	
	if (new_stamina >= 0) global.stamina = new_stamina;
	else if (new_stamina < 1) global.stamina = 0;
}

function recover_stamina()
{
	new_stamina = global.stamina + stamina_to_replenish;
	
	if (new_stamina <= global.max_stamina) global.stamina = new_stamina;
	else if (new_stamina > (global.max_stamina - 1)) global.stamina = global.max_stamina;
}

function buff_stamina()
{
	new_stamina = global.stamina + stamina_buff;
	
	if (new_stamina <= global.max_stamina) global.stamina = new_stamina;
	else global.stamina = global.max_stamina;
}