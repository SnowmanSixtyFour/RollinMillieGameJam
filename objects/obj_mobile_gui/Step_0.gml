// For Finger
for (var i = 0; i < max_fingers; i++)
{
    var mouse_gui_x = device_mouse_x_to_gui(i);
    var mouse_gui_y = device_mouse_y_to_gui(i);

    // Touching Button
    if (device_mouse_check_button_pressed(i, mb_left))
    {
        // Joystick
        if (point_distance(mouse_gui_x, mouse_gui_y, joy_x, joy_y) <= joy_radius)
        {
            if (joy_touch == -1)
            {
                joy_touch = i;
            }
        }

        // Run Button
        else if (point_distance(mouse_gui_x, mouse_gui_y, run_x, run_y) <= run_radius)
        {
            if (run_touch == -1)
            {
                run_touch = i;
                running = !running;
            }
        }
    }
}

// Move Joystick
if (joy_touch != -1)
{
    if (device_mouse_check_button(joy_touch, mb_left))
    {
        var move_x = device_mouse_x_to_gui(joy_touch);
        var move_y = device_mouse_y_to_gui(joy_touch);

        var new_direction = point_direction(joy_x, joy_y, move_x, move_y);
        var distance = point_distance(joy_x, joy_y, move_x, move_y);

        var amount = min(distance, joy_radius);

        stick_x = lengthdir_x(amount, new_direction) / joy_radius;
        stick_y = lengthdir_y(amount, new_direction) / joy_radius;
    }
    else
    {
        joy_touch = -1;
        stick_x = 0;
        stick_y = 0;
    }
}

// Release Run Button
if (run_touch != -1)
{
    if (!device_mouse_check_button(run_touch, mb_left))
    {
        run_touch = -1;
    }
}