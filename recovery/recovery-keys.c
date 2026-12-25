#include <linux/input.h>

#include "recovery_ui.h"
#include "common.h"
#include "extendedcommands.h"

int device_toggle_display(volatile char* key_pressed, int key_code) {
    int alt = key_pressed[KEY_LEFTALT] || key_pressed[KEY_RIGHTALT];
    if (alt && key_code == KEY_L)
        return 1;
    if (ui_get_showing_back_button())
        return 0;
    // Power is reserved for confirmation on W619, never display blanking.
    return get_allow_toggle_display() &&
           (key_code == KEY_HOME || key_code == KEY_MENU || key_code == KEY_END);
}

int device_handle_key(int key_code, int visible) {
    if (visible) {
        switch (key_code) {
            case KEY_CAPSLOCK:
            case KEY_F2:
            case KEY_DOWN:
            case KEY_VOLUMEDOWN:
            case KEY_MENU:
                return HIGHLIGHT_DOWN;

            case KEY_LEFTSHIFT:
            case KEY_F3:
            case KEY_UP:
            case KEY_VOLUMEUP:
            case KEY_HOME:
                return HIGHLIGHT_UP;

            // Measured on W619: the physical power button comes from
            // 7k_handset as raw 107 (KEY_END), which Android's keylayout maps
            // to POWER; recovery sees the raw code. Keep the other power-like
            // codes mapped too. Volume up/down navigates, power confirms.
            case KEY_END:
            case KEY_F11:
            case KEY_POWER:
                return SELECT_ITEM;

            case KEY_LEFTBRACE:
            case KEY_ENTER:
            case BTN_MOUSE:
            case KEY_CAMERA:
            case KEY_F21:
            case KEY_SEND:
                return SELECT_ITEM;

            // 7x27a_kp reports capacitive Back as raw KEY_F4 (62); Android's
            // keylayout translates it to BACK, but recovery reads raw codes.
            case KEY_BACKSPACE:
            case KEY_SEARCH:
                if (!ui_root_menu)
                    return GO_BACK;
                break;
            case KEY_F4:
            case KEY_BACK:
                if (!ui_root_menu)
                    return GO_BACK;
        }
    }

    return NO_ACTION;
}
