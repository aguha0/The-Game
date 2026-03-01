// Check if hitting the left or right side of the room
if (x < 0 || x > room_width) {
    hspeed = -hspeed; // Flip horizontal direction
}

// Check if hitting the top or bottom of the room
if (y < 0 || y > room_height) {
    vspeed = -vspeed; // Flip vertical direction
}

// Check if health is gone
if (hp <= 0) {
    instance_destroy(); // Die when health hits zero
}

// Slowly return to normal color (white)
image_blend = lerp(image_blend, c_white, 0.1);