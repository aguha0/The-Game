// Step Event of Obj_pixeldiver
v_speed += 0.3; // Gravity

// Check if moving by 'v_speed' would put us inside a block
if (place_meeting(x, y + v_speed, Obj_Block)) {
    // Move pixel-by-pixel until we actually touch the surface
    while (!place_meeting(x, y + sign(v_speed), Obj_Block)) {
        y += sign(v_speed);
    }
    v_speed = 0; // Stop the falling motion
}

y += v_speed; // Apply the final safe movement
