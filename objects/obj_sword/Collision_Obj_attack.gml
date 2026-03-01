// Check if the sword is actually in the diver's hand
if (is_picked_up == true) {
    
    // Check if the player is pressing Space to attack
    if (keyboard_check_pressed(vk_space)) {
        
        // Subtract 1 health from the enemy
        other.hp -= 1; 
        
        // Flash the enemy red to show they got hit
        other.image_blend = c_red;
        
        // Show the health in the bottom output window
        show_debug_message("Enemy Hit! Remaining HP: " + string(other.hp));
    }
}