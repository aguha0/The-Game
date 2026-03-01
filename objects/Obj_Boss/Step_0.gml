if (instance_exists(Obj_diver)) {
    
    // 2. Calculate the distance to the diver
    var _dist = distance_to_object(Obj_diver);

    // 3. Attack or Move?
    if (_dist <= attack_range) {
        // --- ATTACK LOGIC ---
        speed = 0; // Stop moving to attack
        
        if (!is_attacking) {
            is_attacking = true;
            alarm[0] = 30; // Cooldown timer
            
            // Damage the diver
            with(Obj_diver) {
                hp -= other.damage;
                image_blend = c_red; 
            }
        }
    } else {
        // --- MOVEMENT LOGIC ---
        // Only move if we aren't already attacking
        if (!is_attacking) {
            move_towards_point(Obj_diver.x, Obj_diver.y, 2);
        }
    }
    
} else {
    // 4. If the diver is dead, stop the boss
speed = 0;
}