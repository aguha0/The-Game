if (is_picked_up == true) {
    if (instance_exists(Obj_diver)) {
        // Move the sword 20 pixels to the right and 5 pixels up from the center
        x = Obj_diver.x + 20; 
        y = Obj_diver.y - 5;
        
        // Make the sword stand upright (0 is flat, 90 is up)
        image_angle = 0; 
        
        // Ensure it stays on top of the diver visually
        depth = Obj_diver.depth - 1;
    }
}