// 1. Check if all piranhas (Obj_attack) are dead
if (!instance_exists(Obj_attack)) 
{
    // 2. Only spawn the key if it hasn't been spawned yet
    if (!instance_exists(Obj_Key)) 
    {
        // 3. Create the key in the middle of the room
        instance_create_layer(room_width / 2, room_height / 2, "Instances", Obj_Key);
    }
}
// Check if the key doesn't exist and all enemies are gone
// Use // to "comment out" the parts you aren't using yet
if (instance_number(Obj_Key) == 0) { 
    // This will now only wait for the key to be gone
    // insert your "win" or "open door" code here
}

    instance_create_layer(room_width/2, room_height/2, "Instances", Obj_Key);
	{
//if (instance_number(obj_enemy) == 0) {
    instance_create_layer(x, y, "Instances", Obj_Key);
}
//if (instance_number(obj_enemy) == 0 && !instance_exists(obj_key)) {
    show_debug_message("ALL Obj_attack DEAD - SPAWNING Obj_Key");
    instance_create_layer(room_width/2, room_height/2, "Instances", Obj_Key);

// Check if there are zero Obj_attack instances left
if (instance_number(Obj_attack) == 0) {
    // Go to Room 6
    room_goto(Room6); 
}