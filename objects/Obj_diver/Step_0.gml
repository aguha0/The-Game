var _right = keyboard_check (vk_right);
var _left = keyboard_check (vk_left)
var _up = keyboard_check (vk_up);
var _down = keyboard_check (vk_down);

var _xinput = _right - _left;
var _yinput = _down - _up;

x += _xinput * 5;
y += _yinput * 5;


// Look for a sword within 32 pixels
var _inst = instance_place(x, y, obj_sword);

if (_inst != noone) { // If a sword is found
    if (keyboard_check_pressed(ord("E"))) {
        _inst.is_picked_up = true;
        _inst.owner = id;
    }
}
