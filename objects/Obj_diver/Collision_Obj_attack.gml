if (!is_invincible) {
    hp -= 10;            // Take damage
    is_invincible = true; // Turn on protection
    alarm[0] = 60;       // Set timer (1 second at 60fps)
    
    image_alpha = 0.5;   // Optional: Make the diver transparent to show they were hit
    
    // Destroy the attack so it doesn't hit twice
    with(other) {
        instance_destroy();
    }
}
// If the diver can be hit
if (can_be_hit) {
    hp -= 10;          // Take away 10 HP
    can_be_hit = false; // Turn off damage temporarily
    alarm[0] = 30;      // Set a timer for 0.5 seconds to turn it back on
    
    // Visual feedback
    image_blend = c_red; 
    
    // Optional: Destroy the attack object after it hits
    with(other) {
        instance_destroy();
    }
}