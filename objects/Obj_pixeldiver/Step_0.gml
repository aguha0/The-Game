var _left = keyboard_check(vk_left);
var _right = keyboard_check(vk_right);
var _jump = keyboard_check_pressed(vk_up);

h_speed = (_right - _left) * 4;
v_speed += 0.3; 

if (place_meeting(x + h_speed, y, Obj_Block)) {
    while (!place_meeting(x + sign(h_speed), y, Obj_Block)) {
        x += sign(h_speed);
    }
    h_speed = 0;
}
x += h_speed;

if (place_meeting(x, y + v_speed, Obj_Block)) {
    while (!place_meeting(x, y + sign(v_speed), Obj_Block)) {
        y += sign(v_speed);
    }
    v_speed = 0;
}

if (place_meeting(x, y + 1, Obj_Block) && _jump) {
    v_speed = -9;
}

y += v_speed;
