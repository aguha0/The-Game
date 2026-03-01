h_speed = 2;        // How fast the enemy walks
v_speed = 0;        // Gravity speed
target = Obj_PointB; // Start by walking toward Point B
// 1. GRAVITY (Standing on Obj_Block)
v_speed += 0.3; 

if (place_meeting(x, y + v_speed, Obj_Block)) {
    while (!place_meeting(x, y + sign(v_speed), Obj_Block)) {
        y += sign(v_speed);
    }
    v_speed = 0;
}
y += v_speed;

// 2. PATROL (Moving between Point A and Point B)
// Calculate direction towards the target (1 for right, -1 for left)
var _dir = sign(target.x - x);
x += _dir * h_speed;

// 3. TURNING (Flip the sprite)
if (_dir != 0) {
    image_xscale = _dir; // Flips the sprite based on direction
}

// 4. SWAP TARGETS (When reaching a point)
if (distance_to_point(target.x, y) < h_speed) {
    if (target == Obj_PointB) {
        target = Obj_PointA;
    } else {
        target = Obj_PointB;
    }
}