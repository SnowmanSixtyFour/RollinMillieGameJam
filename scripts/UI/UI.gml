/// @desc Draw ImGM UIs

// Variables
default_x = 0
default_y = 0;
default_width = 50;
default_height = 50;

default_input_width = 100;

// If ImGM loaded
if (instance_number(obj_ImGM) > 0)
{
	function ui_position(new_x = default_x, new_y = default_y)
	{
		ImGui.SetNextWindowPos(new_x, new_y);
	}
	
	function ui_size(new_width = default_width, new_height = default_height)
	{
		ImGui.SetNextWindowSize(new_width, new_height);
	}
	
	function ui_input_string(name, value, width = default_input_width)
	{
		return ImGui.InputText(name, value, ImGui.SetNextItemWidth(width));
	}
	
	function ui_input_int(name, value, width = default_input_width)
	{
		return ImGui.InputInt(name, value, ImGui.SetNextItemWidth(width));
	}
	
	function ui_yes_no(window_name = "Warning!", window_text = "Continue?", yes = "Yes", no = "No", new_width = 500)
	{
		var output = undefined;
		
		ImGui.SetNextWindowPos((window_get_width() / 2) - (new_width / 2), 30);
		ImGui.SetNextWindowSize(new_width, 200);
		if (ImGui.Begin(window_name, true, ImGuiWindowFlags.NoResize))
		{
			ImGui.Text(window_text);
			
			if (ImGui.Button(yes))
			{
				output = true;
			}
			
			if (ImGui.Button(no))
			{
				output = false;
			}
		}
		ImGui.End();
		
		return output;
	}
	
	function ui_window(ui_name = "Controls", callback)
	{
		if (ImGui.Begin(ui_name, true, ImGuiWindowFlags.NoResize))
		{
			callback();
		}
		ImGui.End();
	}
	
	function ui_button(text, ui_name = "Controls", callback)
	{
		// Draw Button
		ImGui.Begin(ui_name, true, ImGuiWindowFlags.NoResize);
		if (ImGui.Button(text))
		{
			callback();
		}
		ImGui.End();
	}
}