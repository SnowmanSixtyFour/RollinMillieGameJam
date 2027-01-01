function restart_game()
{
	global.score = 0;
	
	global.stamina = global.max_stamina;
	global.presents = 0;
	global.hit_at_all = false;
	
	global.final_time = "0:00";
	global.final_rank = "F";
	
	global.has_rank = true;
}

function best_rank_valid()
{
	if (global.best_rank != "S"
		and global.best_rank != "A"
		and global.best_rank != "B"
		and global.best_rank != "C"
		and global.best_rank != "D"
		and global.best_rank != "F")
	{
		global.best_rank = "";
		save_file();
		
		return false;
	}
	else return true;
}

function set_fullscreen(fullscreen)
{
	window_set_fullscreen(fullscreen);
}

function play_music(music, priority = 1, loop = false)
{
	if (!audio_is_playing(music))
	{
		audio_play_sound(music, priority, loop);
	}
}

function stop_music(music)
{
	if (audio_is_playing(music))
	{
		audio_stop_sound(music);
	}
}

/// @desc Returns a string for a virtual keyboard key
/// @param KeyValue
function key_to_string(argument0){
	
	switch argument0
	{
		case	65:		return "A"       
		case	66:		return "B"       
		case	67:		return "C"       
		case	68:		return "D"       
		case	69:		return "E"       
		case	70:		return "F"       
		case	71:		return "G"       
		case	72:		return "H"       
		case	73:		return "I"       
		case	74:		return "J"       
		case	75:		return "K"       
		case	76:		return "L"       
		case	77:		return "M"       
		case	78:		return "N"       
		case	79:		return "O"       
		case	80:		return "P"       
		case	81:		return "Q"       
		case	82:		return "R"       
		case	83:		return "S"       
		case	84:		return "T"       
		case	85:		return "U"       
		case	86:		return "V"       
		case	87:		return "W"       
		case	88:		return "X"       
		case	89:		return "Y"       
		case	90:		return "Z"       
		case	162:	return "L CTRL"		 
		case	163:	return "R CTRL"		 
		case	164:	return "L ALT"       
		case	165:	return "R ALT"       
		case	186:	return ";"
		case	222:	return "'"
		case	13:		return "ENTER"
		case	220:	return	"\\"
		case	8:		return	"BACKSPACE"
		case	219:	return "["
		case	221:	return "]"
		case	188:	return ","
		case	190:	return "."
		case	191:	return "/"
		case	16:		return "SHIFT"
		case	9:		return "TAB"
		case	27:		return "ESCAPE"
		case	192:	return "`"
		case	48:		return "0"
		case	49:		return "1"
		case	50:		return "2"
		case	51:		return "3"
		case	52:		return "4"
		case	53:		return "5"
		case	54:		return "6"
		case	55:		return "7"
		case	56:		return "8"
		case	57:		return "9"
		
		case	96:		return "NUM 0"
		case	97:		return "NUM 1"
		case	98:		return "NUM 2"
		case	99:		return "NUM 3"
		case	100:	return "NUM 4"
		case	101:	return "NUM 5"
		case	102:	return "NUM 6"
		case	103:	return "NUM 7"
		case	104:	return "NUM 8"
		case	105:	return "NUM 9"
		case	111:	return "NUM /"
		case	106:	return "NUM *"
		case	107:	return "NUM +"
		case	110:	return "NUM ."
		case	109:	return "NUM -"
		
		case	112:	return "F1"
		case	113:	return "F2"
		case	114:	return "F3"
		case	115:	return "F4"
		case	116:	return "F5"
		case	117:	return "F6"
		case	118:	return "F7"
		case	119:	return "F8"
		case	120:	return "F9"
		case	121:	return "F10"
		case	122:	return "F11"
		case	123:	return "F12"
		case	145:	return "SCROLL LOCK"
		case	19:		return "PAUSE"
		case	20:		return "CAPS LOCK"
		case	189:	return "-"
		case	187:	return "="
		case	45:		return "INSERT"
		case	36:		return "HOME"
		case	33:		return "PAGE UP"
		case	34:		return "PAGE DOWN"
		case	35:		return "END"
		case	46:		return "DELETE"
		case	144:	return "NUM LOCK"
		case	38:		return "UP"
		case	40:		return "DOWN"
		case	37:		return "LEFT"
		case	39:		return "RIGHT"
		case	91:		return "L WINDOWS"
		case	92:		return "R WINDOWS"
		case	32:		return "SPACE"
		case	0:		return " "
		case	179:	return "PLAY"
		case	173:	return "MUTE"
		case	174:	return "VOLUME DOWN"
		case	175:	return "VOLUME UP"

		default:		return "?"
	}
}