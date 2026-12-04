global.ui_tapped = false;

slot_count = 5;
slot_w = 64;
slot_h = 64;
slot_gap = 12;
slot_start_x = 70; // Top-left of slot 0
slot_start_y = 992;
tap_padding = 6;    // Extra margin for thumb accuracy on mobile

slots = array_create(slot_count);
for (var i = 0; i < slot_count; i++) {
    var sx = slot_start_x + i * (slot_w + slot_gap);
    var sy = slot_start_y;
    slots[i] = { x1: sx, y1: sy, x2: sx + slot_w, y2: sy + slot_h };
}