// Destroy the key so you "pick it up"
instance_destroy(other);

// Go to the next room in your Asset Browser list
if (room_next(room) != -1) {
    room_goto_next();
} else {
    show_debug_message("No more levels!");
}
is_invincible = false; // This "sets" the variable so the game knows it exists