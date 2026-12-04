global.ui_tapped = false;

var tapped = device_mouse_check_button_pressed(0, mb_left);

var mx = device_mouse_x_to_gui(0); // Swap to device_mouse_x_to_gui(0) if using Draw GUI
var my = device_mouse_y_to_gui(0); // Swap to device_mouse_y_to_gui(0) if using Draw GUI

for (var i = 0; i < slot_count; i++) {
    var key_pressed = keyboard_check_pressed(ord("1") + i);

    var s = slots[i];
    var slot_tapped = tapped && point_in_rectangle(
        mx, my,
        s.x1 - tap_padding, s.y1 - tap_padding,
        s.x2 + tap_padding, s.y2 + tap_padding
    );

    if (slot_tapped) {
        global.ui_tapped = true; // Mark tap as consumed by UI
    }

    if (key_pressed || slot_tapped) && (!oPlayer.prohibited && oPlayer.alive) {
        UseItem(i); // Replace with your existing item-use code
        break;
    }
}