/// @desc Set GUI Windows

// Level Editor
if (!testing)
{
	ImGui.Begin("Controls");
	if (ImGui.Button("Click Me")) {
		show_debug_message("Button pressed!");
	}
	ImGui.End();
}