if (keyboard_check(vk_up))
    scroll_by(-button_scroll);
if (keyboard_check(vk_down))
    scroll_by(button_scroll);

if (keyboard_check_pressed(vk_pageup))
    scroll_by(-page_scroll);
if (keyboard_check_pressed(vk_pagedown))
    scroll_by(page_scroll);

if (position_meeting(mouse_x, mouse_y ,id)) {
    if (mouse_wheel_up())
        scroll_by(-wheel_scroll);
    if (mouse_wheel_down())
        scroll_by(wheel_scroll);
}