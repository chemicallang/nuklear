public namespace nuklear {

protected struct ffi {
    // Context management
    @extern
    func nk_allocate_context() : *mut nk_context;

    @extern
    func nk_init_with_default_font(ctx : *mut nk_context);

    @extern
    func nk_init_fixed(ctx : *mut nk_context, memory : *mut void, size : size_t, font : *nk_user_font) : bool;
    
    @extern
    func nk_init_default(ctx : *mut nk_context, font : *nk_user_font) : bool;
    
    @extern
    func nk_free(ctx : *mut nk_context);
    
    @extern
    func nk_clear(ctx : *mut nk_context);

    // Input handling
    @extern
    func nk_input_begin(ctx : *mut nk_context);
    
    @extern
    func nk_input_end(ctx : *mut nk_context);
    
    @extern
    func nk_input_motion(ctx : *mut nk_context, x : int, y : int);
    
    @extern
    func nk_input_key(ctx : *mut nk_context, key : int, down : bool);
    
    @extern
    func nk_input_button(ctx : *mut nk_context, id : int, x : int, y : int, down : bool);
    
    @extern
    func nk_input_scroll(ctx : *mut nk_context, val : nk_vec2);
    
    @extern
    func nk_input_char(ctx : *mut nk_context, c : char);
    
    @extern
    func nk_input_unicode(ctx : *mut nk_context, rune : u32);

    // Window management
    @extern
    func nk_begin(ctx : *mut nk_context, title : *char, bounds : nk_rect, flags : nk_flags) : bool;
    
    @extern
    func nk_end(ctx : *mut nk_context);

    // Layout
    @extern
    func nk_layout_row_dynamic(ctx : *mut nk_context, height : float, cols : int);
    
    @extern
    func nk_layout_row_static(ctx : *mut nk_context, height : float, item_width : int, cols : int);
    
    @extern
    func nk_layout_row_begin(ctx : *mut nk_context, format : int, height : float, cols : int);
    
    @extern
    func nk_layout_row_push(ctx : *mut nk_context, value : float);
    
    @extern
    func nk_layout_row_end(ctx : *mut nk_context);

    // Widgets
    @extern
    func nk_button_label(ctx : *mut nk_context, title : *char) : bool;
    
    @extern
    func nk_button_color(ctx : *mut nk_context, c : nk_color) : bool;
    
    @extern
    func nk_label(ctx : *mut nk_context, text : *char, align : nk_flags);
    
    @extern
    func nk_label_colored(ctx : *mut nk_context, text : *char, align : nk_flags, c : nk_color);
    
    @extern
    func nk_slider_float(ctx : *mut nk_context, min : float, val : *mut float, max : float, step : float) : bool;
    
    @extern
    func nk_checkbox_label(ctx : *mut nk_context, label : *char, active : *mut bool) : bool;
    
    @extern
    func nk_option_label(ctx : *mut nk_context, label : *char, is_active : bool) : bool;
    
    @extern
    func nk_property_int(ctx : *mut nk_context, name : *char, min : int, val : *mut int, max : int, step : int, inc_per_pixel : float);
    
    @extern
    func nk_property_float(ctx : *mut nk_context, name : *char, min : float, val : *mut float, max : float, step : float, inc_per_pixel : float);

    // Groups & Trees
    @extern
    func nk_group_begin(ctx : *mut nk_context, title : *char, flags : nk_flags) : bool;
    
    @extern
    func nk_group_end(ctx : *mut nk_context);
    
    @extern
    func nk_tree_push_hashed(ctx : *mut nk_context, type : int, title : *char, state : int, hash : *char, len : int, seed : int) : bool;
    
    @extern
    func nk_tree_pop(ctx : *mut nk_context);

    // Popups
    @extern
    func nk_popup_begin(ctx : *mut nk_context, type : int, title : *char, flags : nk_flags, bounds : nk_rect) : bool;
    
    @extern
    func nk_popup_close(ctx : *mut nk_context);
    
    @extern
    func nk_popup_end(ctx : *mut nk_context);

    // Comboboxes
    @extern
    func nk_combo_begin_label(ctx : *mut nk_context, selected : *char, size : nk_vec2) : bool;
    
    @extern
    func nk_combo_end(ctx : *mut nk_context);

    // Text & Font
    @extern
    func nk_text_widget(ctx : *mut nk_context, text : *char, len : int, align : nk_flags);

    // Drawing
    @extern
    func nk_window_get_canvas(ctx : *mut nk_context) : *mut nk_command_buffer;
    
    @extern
    func nk_stroke_line(b : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, line_thickness : float, c : nk_color);
    
    @extern
    func nk_stroke_rect(b : *mut nk_command_buffer, r : nk_rect, rounding : float, line_thickness : float, c : nk_color);
    
    @extern
    func nk_fill_rect(b : *mut nk_command_buffer, r : nk_rect, rounding : float, c : nk_color);
    
    @extern
    func nk_fill_circle(b : *mut nk_command_buffer, r : nk_rect, c : nk_color);
    
    @extern
    func nk_fill_triangle(b : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, x2 : float, y2 : float, c : nk_color);
}

// Opaque types
public struct nk_context {}
public struct nk_user_font {}
public struct nk_buffer {}
public struct nk_allocator {}
public struct nk_command_buffer {}

// Non-opaque types (mirroring C)
@extern
public struct nk_rect {
    public var x : float
    public var y : float
    public var w : float
    public var h : float
}

@extern
public struct nk_color {
    public var r : u8
    public var g : u8
    public var b : u8
    public var a : u8
}

@extern
public struct nk_vec2 {
    public var x : float
    public var y : float
}

public type nk_flags = uint;

}
