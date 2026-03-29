public namespace nuklear {

public type nk_byte = u8;
public type nk_short = short;
public type nk_ushort = ushort;
public type nk_int = int;
public type nk_uint = uint;
public type nk_size = ulonglong;
public type nk_bool = int;
public type nk_hash = nk_uint;
public type nk_flags = nk_uint;
public type nk_rune = nk_uint;

@extern
public union nk_handle {
    public var ptr : *mut void
    public var id : int
}

@extern
public struct nk_color {
    public var r : nk_byte
    public var g : nk_byte
    public var b : nk_byte
    public var a : nk_byte
}

@extern
public struct nk_colorf {
    public var r : float
    public var g : float
    public var b : float
    public var a : float
}

@extern
public struct nk_vec2 {
    public var x : float
    public var y : float
}

@extern
public struct nk_vec2i {
    public var x : short
    public var y : short
}

@extern
public struct nk_rect {
    public var x : float
    public var y : float
    public var w : float
    public var h : float
}

@extern
public struct nk_recti {
    public var x : short
    public var y : short
    public var w : short
    public var h : short
}

@extern
public struct nk_image {
    public var handle : nk_handle
    public var w : nk_ushort
    public var h : nk_ushort
    public var region : [4]nk_ushort
}

@extern
public struct nk_nine_slice {
    public var img : nk_image
    public var l : nk_ushort
    public var t : nk_ushort
    public var r : nk_ushort
    public var b : nk_ushort
}

@extern
public struct nk_scroll {
    public var x : nk_uint
    public var y : nk_uint
}

@extern
public struct nk_draw_null_texture {
    public var texture : nk_handle
    public var uv : nk_vec2
}

@extern
public struct nk_list_view {
    public var begin : int
    public var end : int
    public var count : int
    public var total_height : float
    public var ctx : *mut nk_context
    public var scroll_pointer : *mut nk_uint
    public var scroll_value : nk_uint
}

public struct nk_allocator {}
public struct nk_buffer {}
public struct nk_command {}
public struct nk_command_buffer {}
public struct nk_context {}
public struct nk_convert_config {}
public struct nk_draw_command {}
public struct nk_panel {}
public struct nk_style_button {}
@extern
public struct nk_user_font {
    public var userdata : nk_handle
    public var height : float
    public var width : *void
    public var query : *void
    public var texture : nk_handle
}
public struct nk_window {}

public struct ffi {
    @extern
    func nk_allocate_context() : *mut nk_context;

    @extern
    func nk_free_context(ctx : *mut nk_context);

    @extern
    func nk_init_with_default_font(ctx : *mut nk_context) : nk_bool;

    @extern
    func nk_init_default(ctx : *mut nk_context, font : *nk_user_font) : nk_bool;

    @extern
    func nk_init_fixed(ctx : *mut nk_context, memory : *mut void, size : nk_size, font : *nk_user_font) : nk_bool;

    @extern
    func nk_init(ctx : *mut nk_context, alloc : *nk_allocator, font : *nk_user_font) : nk_bool;

    @extern
    func nk_init_custom(ctx : *mut nk_context, cmds : *mut nk_buffer, pool : *mut nk_buffer, font : *nk_user_font) : nk_bool;

    @extern
    func nk_clear(ctx : *mut nk_context);

    @extern
    func nk_free(ctx : *mut nk_context);

    @extern
    func nk_style_set_font(ctx : *mut nk_context, font : *nk_user_font);

    @extern
    func nk_get_default_font() : *nk_user_font;

    @extern
    func nk_input_begin(ctx : *mut nk_context);

    @extern
    func nk_input_motion(ctx : *mut nk_context, x : int, y : int);

    @extern
    func nk_input_key(ctx : *mut nk_context, key : int, down : nk_bool);

    @extern
    func nk_input_button(ctx : *mut nk_context, id : int, x : int, y : int, down : nk_bool);

    @extern
    func nk_input_scroll(ctx : *mut nk_context, val : nk_vec2);

    @extern
    func nk_input_char(ctx : *mut nk_context, c : char);

    @extern
    func nk_input_unicode(ctx : *mut nk_context, rune : nk_rune);

    @extern
    func nk_input_end(ctx : *mut nk_context);

    @extern
    func nk_begin(ctx : *mut nk_context, title : *char, bounds : nk_rect, flags : nk_flags) : nk_bool;

    @extern
    func nk_begin_titled(ctx : *mut nk_context, name : *char, title : *char, bounds : nk_rect, flags : nk_flags) : nk_bool;

    @extern
    func nk_end(ctx : *mut nk_context);

    @extern
    func nk_window_find(ctx : *nk_context, name : *char) : *mut nk_window;

    @extern
    func nk_window_get_bounds(ctx : *nk_context) : nk_rect;

    @extern
    func nk_window_get_position(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_window_get_size(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_window_get_width(ctx : *nk_context) : float;

    @extern
    func nk_window_get_height(ctx : *nk_context) : float;

    @extern
    func nk_window_get_panel(ctx : *nk_context) : *mut nk_panel;

    @extern
    func nk_window_get_content_region(ctx : *nk_context) : nk_rect;

    @extern
    func nk_window_get_content_region_min(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_window_get_content_region_max(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_window_get_content_region_size(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_window_get_canvas(ctx : *nk_context) : *mut nk_command_buffer;

    @extern
    func nk_window_get_scroll(ctx : *nk_context, offset_x : *mut nk_uint, offset_y : *mut nk_uint);

    @extern
    func nk_window_has_focus(ctx : *nk_context) : nk_bool;

    @extern
    func nk_window_is_hovered(ctx : *nk_context) : nk_bool;

    @extern
    func nk_window_is_collapsed(ctx : *nk_context, name : *char) : nk_bool;

    @extern
    func nk_window_is_closed(ctx : *nk_context, name : *char) : nk_bool;

    @extern
    func nk_window_is_hidden(ctx : *nk_context, name : *char) : nk_bool;

    @extern
    func nk_window_is_active(ctx : *nk_context, name : *char) : nk_bool;

    @extern
    func nk_window_is_any_hovered(ctx : *nk_context) : nk_bool;

    @extern
    func nk_item_is_any_active(ctx : *nk_context) : nk_bool;

    @extern
    func nk_window_set_bounds(ctx : *mut nk_context, name : *char, bounds : nk_rect);

    @extern
    func nk_window_set_position(ctx : *mut nk_context, name : *char, pos : nk_vec2);

    @extern
    func nk_window_set_size(ctx : *mut nk_context, name : *char, size : nk_vec2);

    @extern
    func nk_window_set_focus(ctx : *mut nk_context, name : *char);

    @extern
    func nk_window_set_scroll(ctx : *mut nk_context, offset_x : nk_uint, offset_y : nk_uint);

    @extern
    func nk_window_close(ctx : *mut nk_context, name : *char);

    @extern
    func nk_window_collapse(ctx : *mut nk_context, name : *char, state : int);

    @extern
    func nk_window_collapse_if(ctx : *mut nk_context, name : *char, state : int, cond : int);

    @extern
    func nk_window_show(ctx : *mut nk_context, name : *char, state : int);

    @extern
    func nk_window_show_if(ctx : *mut nk_context, name : *char, state : int, cond : int);

    @extern
    func nk_rule_horizontal(ctx : *mut nk_context, color : nk_color, rounding : nk_bool);

    @extern
    func nk_layout_set_min_row_height(ctx : *mut nk_context, height : float);

    @extern
    func nk_layout_reset_min_row_height(ctx : *mut nk_context);

    @extern
    func nk_layout_widget_bounds(ctx : *nk_context) : nk_rect;

    @extern
    func nk_layout_ratio_from_pixel(ctx : *nk_context, pixel_width : float) : float;

    @extern
    func nk_layout_row_dynamic(ctx : *mut nk_context, height : float, cols : int);

    @extern
    func nk_layout_row_static(ctx : *mut nk_context, height : float, item_width : int, cols : int);

    @extern
    func nk_layout_row_begin(ctx : *mut nk_context, format : int, row_height : float, cols : int);

    @extern
    func nk_layout_row_push(ctx : *mut nk_context, value : float);

    @extern
    func nk_layout_row_end(ctx : *mut nk_context);

    @extern
    func nk_layout_row(ctx : *mut nk_context, format : int, height : float, cols : int, ratio : *float);

    @extern
    func nk_layout_row_template_begin(ctx : *mut nk_context, row_height : float);

    @extern
    func nk_layout_row_template_push_dynamic(ctx : *mut nk_context);

    @extern
    func nk_layout_row_template_push_variable(ctx : *mut nk_context, min_width : float);

    @extern
    func nk_layout_row_template_push_static(ctx : *mut nk_context, width : float);

    @extern
    func nk_layout_row_template_end(ctx : *mut nk_context);

    @extern
    func nk_layout_space_begin(ctx : *mut nk_context, format : int, height : float, widget_count : int);

    @extern
    func nk_layout_space_push(ctx : *mut nk_context, bounds : nk_rect);

    @extern
    func nk_layout_space_end(ctx : *mut nk_context);

    @extern
    func nk_layout_space_bounds(ctx : *nk_context) : nk_rect;

    @extern
    func nk_layout_space_to_screen(ctx : *nk_context, vec : nk_vec2) : nk_vec2;

    @extern
    func nk_layout_space_to_local(ctx : *nk_context, vec : nk_vec2) : nk_vec2;

    @extern
    func nk_layout_space_rect_to_screen(ctx : *nk_context, bounds : nk_rect) : nk_rect;

    @extern
    func nk_layout_space_rect_to_local(ctx : *nk_context, bounds : nk_rect) : nk_rect;

    @extern
    func nk_spacer(ctx : *mut nk_context);

    @extern
    func nk_group_begin(ctx : *mut nk_context, title : *char, flags : nk_flags) : nk_bool;

    @extern
    func nk_group_begin_titled(ctx : *mut nk_context, name : *char, title : *char, flags : nk_flags) : nk_bool;

    @extern
    func nk_group_end(ctx : *mut nk_context);

    @extern
    func nk_group_scrolled_offset_begin(ctx : *mut nk_context, x_offset : *mut nk_uint, y_offset : *mut nk_uint, title : *char, flags : nk_flags) : nk_bool;

    @extern
    func nk_group_scrolled_begin(ctx : *mut nk_context, offset : *mut nk_scroll, title : *char, flags : nk_flags) : nk_bool;

    @extern
    func nk_group_scrolled_end(ctx : *mut nk_context);

    @extern
    func nk_group_get_scroll(ctx : *mut nk_context, id : *char, x_offset : *mut nk_uint, y_offset : *mut nk_uint);

    @extern
    func nk_group_set_scroll(ctx : *mut nk_context, id : *char, x_offset : nk_uint, y_offset : nk_uint);

    @extern
    func nk_tree_push_hashed(ctx : *mut nk_context, type : int, title : *char, state : int, hash : *char, len : int, seed : int) : nk_bool;

    @extern
    func nk_tree_image_push_hashed(ctx : *mut nk_context, type : int, image : nk_image, title : *char, state : int, hash : *char, len : int, seed : int) : nk_bool;

    @extern
    func nk_tree_pop(ctx : *mut nk_context);

    @extern
    func nk_tree_state_push(ctx : *mut nk_context, type : int, title : *char, state : *mut int) : nk_bool;

    @extern
    func nk_tree_state_image_push(ctx : *mut nk_context, type : int, image : nk_image, title : *char, state : *mut int) : nk_bool;

    @extern
    func nk_tree_state_pop(ctx : *mut nk_context);

    @extern
    func nk_tree_element_push_hashed(ctx : *mut nk_context, type : int, title : *char, state : int, selected : *mut nk_bool, hash : *char, len : int, seed : int) : nk_bool;

    @extern
    func nk_tree_element_image_push_hashed(ctx : *mut nk_context, type : int, image : nk_image, title : *char, state : int, selected : *mut nk_bool, hash : *char, len : int, seed : int) : nk_bool;

    @extern
    func nk_tree_element_pop(ctx : *mut nk_context);

    @extern
    func nk_list_view_begin(ctx : *mut nk_context, out : *mut nk_list_view, id : *char, flags : nk_flags, row_height : int, row_count : int) : nk_bool;

    @extern
    func nk_list_view_end(list : *mut nk_list_view);

    @extern
    func nk_widget(bounds : *mut nk_rect, ctx : *nk_context) : int;

    @extern
    func nk_widget_fitting(bounds : *mut nk_rect, ctx : *nk_context, item_padding : nk_vec2) : int;

    @extern
    func nk_widget_bounds(ctx : *nk_context) : nk_rect;

    @extern
    func nk_widget_position(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_widget_size(ctx : *nk_context) : nk_vec2;

    @extern
    func nk_widget_width(ctx : *nk_context) : float;

    @extern
    func nk_widget_height(ctx : *nk_context) : float;

    @extern
    func nk_widget_is_hovered(ctx : *nk_context) : nk_bool;

    @extern
    func nk_widget_is_mouse_clicked(ctx : *nk_context, button : int) : nk_bool;

    @extern
    func nk_widget_has_mouse_click_down(ctx : *nk_context, button : int, down : nk_bool) : nk_bool;

    @extern
    func nk_spacing(ctx : *mut nk_context, cols : int);

    @extern
    func nk_widget_disable_begin(ctx : *mut nk_context);

    @extern
    func nk_widget_disable_end(ctx : *mut nk_context);

    @extern
    func nk_text(ctx : *mut nk_context, text : *char, len : int, align : nk_flags);

    @extern
    func nk_text_colored(ctx : *mut nk_context, text : *char, len : int, align : nk_flags, color : nk_color);

    @extern
    func nk_text_wrap(ctx : *mut nk_context, text : *char, len : int);

    @extern
    func nk_text_wrap_colored(ctx : *mut nk_context, text : *char, len : int, color : nk_color);

    @extern
    func nk_label(ctx : *mut nk_context, text : *char, align : nk_flags);

    @extern
    func nk_label_colored(ctx : *mut nk_context, text : *char, align : nk_flags, color : nk_color);

    @extern
    func nk_label_wrap(ctx : *mut nk_context, text : *char);

    @extern
    func nk_label_colored_wrap(ctx : *mut nk_context, text : *char, color : nk_color);

    @extern
    func nk_image(ctx : *mut nk_context, image : nk_image);

    @extern
    func nk_image_color(ctx : *mut nk_context, image : nk_image, color : nk_color);

    @extern
    func nk_value_bool(ctx : *mut nk_context, prefix : *char, value : int);

    @extern
    func nk_value_int(ctx : *mut nk_context, prefix : *char, value : int);

    @extern
    func nk_value_uint(ctx : *mut nk_context, prefix : *char, value : uint);

    @extern
    func nk_value_float(ctx : *mut nk_context, prefix : *char, value : float);

    @extern
    func nk_value_color_byte(ctx : *mut nk_context, prefix : *char, value : nk_color);

    @extern
    func nk_value_color_float(ctx : *mut nk_context, prefix : *char, value : nk_color);

    @extern
    func nk_value_color_hex(ctx : *mut nk_context, prefix : *char, value : nk_color);

    @extern
    func nk_button_text(ctx : *mut nk_context, title : *char, len : int) : nk_bool;

    @extern
    func nk_button_label(ctx : *mut nk_context, title : *char) : nk_bool;

    @extern
    func nk_button_color(ctx : *mut nk_context, color : nk_color) : nk_bool;

    @extern
    func nk_button_symbol(ctx : *mut nk_context, symbol : int) : nk_bool;

    @extern
    func nk_button_image(ctx : *mut nk_context, image : nk_image) : nk_bool;

    @extern
    func nk_button_symbol_label(ctx : *mut nk_context, symbol : int, title : *char, align : nk_flags) : nk_bool;

    @extern
    func nk_button_symbol_text(ctx : *mut nk_context, symbol : int, title : *char, len : int, align : nk_flags) : nk_bool;

    @extern
    func nk_button_image_label(ctx : *mut nk_context, image : nk_image, title : *char, align : nk_flags) : nk_bool;

    @extern
    func nk_button_image_text(ctx : *mut nk_context, image : nk_image, title : *char, len : int, align : nk_flags) : nk_bool;

    @extern
    func nk_button_set_behavior(ctx : *mut nk_context, behavior : int);

    @extern
    func nk_button_push_behavior(ctx : *mut nk_context, behavior : int) : nk_bool;

    @extern
    func nk_button_pop_behavior(ctx : *mut nk_context) : nk_bool;

    @extern
    func nk_check_text(ctx : *mut nk_context, text : *char, len : int, active : nk_bool) : nk_bool;

    @extern
    func nk_check_label(ctx : *mut nk_context, label : *char, active : nk_bool) : nk_bool;

    @extern
    func nk_checkbox_text(ctx : *mut nk_context, text : *char, len : int, active : *mut nk_bool) : nk_bool;

    @extern
    func nk_checkbox_label(ctx : *mut nk_context, label : *char, active : *mut nk_bool) : nk_bool;

    @extern
    func nk_option_text(ctx : *mut nk_context, text : *char, len : int, active : nk_bool) : nk_bool;

    @extern
    func nk_option_label(ctx : *mut nk_context, label : *char, active : nk_bool) : nk_bool;

    @extern
    func nk_radio_text(ctx : *mut nk_context, text : *char, len : int, active : *mut nk_bool) : nk_bool;

    @extern
    func nk_radio_label(ctx : *mut nk_context, label : *char, active : *mut nk_bool) : nk_bool;

    @extern
    func nk_selectable_label(ctx : *mut nk_context, title : *char, align : nk_flags, value : *mut nk_bool) : nk_bool;

    @extern
    func nk_selectable_text(ctx : *mut nk_context, title : *char, len : int, align : nk_flags, value : *mut nk_bool) : nk_bool;

    @extern
    func nk_slider_float(ctx : *mut nk_context, min_value : float, value : *mut float, max_value : float, value_step : float) : nk_bool;

    @extern
    func nk_slide_float(ctx : *mut nk_context, min_value : float, value : float, max_value : float, value_step : float) : float;

    @extern
    func nk_slide_int(ctx : *mut nk_context, min_value : int, value : int, max_value : int, value_step : int) : int;

    @extern
    func nk_slider_int(ctx : *mut nk_context, min_value : int, value : *mut int, max_value : int, value_step : int) : nk_bool;

    @extern
    func nk_progress(ctx : *mut nk_context, current : *mut nk_size, max_value : nk_size, modifiable : nk_bool) : nk_bool;

    @extern
    func nk_prog(ctx : *mut nk_context, current : nk_size, max_value : nk_size, modifiable : nk_bool) : nk_size;

    @extern
    func nk_property_int(ctx : *mut nk_context, name : *char, min_value : int, value : *mut int, max_value : int, step : int, inc_per_pixel : float) : nk_bool;

    @extern
    func nk_property_float(ctx : *mut nk_context, name : *char, min_value : float, value : *mut float, max_value : float, step : float, inc_per_pixel : float) : nk_bool;

    @extern
    func nk_property_double(ctx : *mut nk_context, name : *char, min_value : double, value : *mut double, max_value : double, step : double, inc_per_pixel : float) : nk_bool;

    @extern
    func nk_propertyi(ctx : *mut nk_context, name : *char, min_value : int, value : int, max_value : int, step : int, inc_per_pixel : float) : int;

    @extern
    func nk_propertyf(ctx : *mut nk_context, name : *char, min_value : float, value : float, max_value : float, step : float, inc_per_pixel : float) : float;

    @extern
    func nk_propertyd(ctx : *mut nk_context, name : *char, min_value : double, value : double, max_value : double, step : double, inc_per_pixel : float) : double;

    @extern
    func nk_chart_begin(ctx : *mut nk_context, type : int, count : int, min_value : float, max_value : float) : nk_bool;

    @extern
    func nk_chart_begin_colored(ctx : *mut nk_context, type : int, color : nk_color, highlight : nk_color, count : int, min_value : float, max_value : float) : nk_bool;

    @extern
    func nk_chart_add_slot(ctx : *mut nk_context, type : int, count : int, min_value : float, max_value : float);

    @extern
    func nk_chart_add_slot_colored(ctx : *mut nk_context, type : int, color : nk_color, highlight : nk_color, count : int, min_value : float, max_value : float);

    @extern
    func nk_chart_push_slot(ctx : *mut nk_context, value : float, slot : int) : nk_flags;

    @extern
    func nk_chart_push(ctx : *mut nk_context, value : float) : nk_flags;

    @extern
    func nk_chart_end(ctx : *mut nk_context);

    @extern
    func nk_plot(ctx : *mut nk_context, type : int, values : *float, count : int, offset : int);

    @extern
    func nk_color_picker(ctx : *mut nk_context, color : nk_colorf, format : int) : nk_colorf;

    @extern
    func nk_color_pick(ctx : *mut nk_context, color : *mut nk_colorf, format : int) : nk_bool;

    @extern
    func nk_popup_begin(ctx : *mut nk_context, type : int, title : *char, flags : nk_flags, bounds : nk_rect) : nk_bool;

    @extern
    func nk_popup_close(ctx : *mut nk_context);

    @extern
    func nk_popup_end(ctx : *mut nk_context);

    @extern
    func nk_contextual_begin(ctx : *mut nk_context, flags : nk_flags, size : nk_vec2, trigger_bounds : nk_rect) : nk_bool;

    @extern
    func nk_contextual_item_text(ctx : *mut nk_context, text : *char, len : int, align : nk_flags) : nk_bool;

    @extern
    func nk_contextual_item_label(ctx : *mut nk_context, label : *char, align : nk_flags) : nk_bool;

    @extern
    func nk_contextual_item_image_label(ctx : *mut nk_context, image : nk_image, label : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_contextual_item_image_text(ctx : *mut nk_context, image : nk_image, text : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_contextual_item_symbol_label(ctx : *mut nk_context, symbol : int, label : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_contextual_item_symbol_text(ctx : *mut nk_context, symbol : int, text : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_contextual_close(ctx : *mut nk_context);

    @extern
    func nk_contextual_end(ctx : *mut nk_context);

    @extern
    func nk_tooltip_offset(ctx : *mut nk_context, text : *char, position : int, offset : nk_vec2);

    @extern
    func nk_tooltip_begin(ctx : *mut nk_context, width : float) : nk_bool;

    @extern
    func nk_tooltip_begin_offset(ctx : *mut nk_context, width : float, position : int, offset : nk_vec2) : nk_bool;

    @extern
    func nk_tooltip_end(ctx : *mut nk_context);

    @extern
    func nk_menu_begin_text(ctx : *mut nk_context, title : *char, title_len : int, align : nk_flags, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_label(ctx : *mut nk_context, title : *char, align : nk_flags, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_image(ctx : *mut nk_context, title : *char, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_image_text(ctx : *mut nk_context, title : *char, title_len : int, align : nk_flags, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_image_label(ctx : *mut nk_context, title : *char, align : nk_flags, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_symbol(ctx : *mut nk_context, title : *char, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_symbol_text(ctx : *mut nk_context, title : *char, title_len : int, align : nk_flags, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_begin_symbol_label(ctx : *mut nk_context, title : *char, align : nk_flags, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_menu_item_text(ctx : *mut nk_context, title : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_item_label(ctx : *mut nk_context, title : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_item_image_label(ctx : *mut nk_context, image : nk_image, title : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_item_image_text(ctx : *mut nk_context, image : nk_image, title : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_item_symbol_text(ctx : *mut nk_context, symbol : int, title : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_item_symbol_label(ctx : *mut nk_context, symbol : int, title : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_menu_close(ctx : *mut nk_context);

    @extern
    func nk_menu_end(ctx : *mut nk_context);

    @extern
    func nk_combo_begin_label(ctx : *mut nk_context, selected : *char, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_color(ctx : *mut nk_context, color : nk_color, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_symbol(ctx : *mut nk_context, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_symbol_text(ctx : *mut nk_context, selected : *char, len : int, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_symbol_label(ctx : *mut nk_context, selected : *char, symbol : int, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_image(ctx : *mut nk_context, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_image_text(ctx : *mut nk_context, selected : *char, len : int, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_begin_image_label(ctx : *mut nk_context, selected : *char, image : nk_image, size : nk_vec2) : nk_bool;

    @extern
    func nk_combo_item_text(ctx : *mut nk_context, text : *char, len : int, align : nk_flags) : nk_bool;

    @extern
    func nk_combo_item_label(ctx : *mut nk_context, text : *char, align : nk_flags) : nk_bool;

    @extern
    func nk_combo_item_image_text(ctx : *mut nk_context, image : nk_image, text : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_combo_item_image_label(ctx : *mut nk_context, image : nk_image, text : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_combo_item_symbol_text(ctx : *mut nk_context, symbol : int, text : *char, len : int, alignment : nk_flags) : nk_bool;

    @extern
    func nk_combo_item_symbol_label(ctx : *mut nk_context, symbol : int, label : *char, alignment : nk_flags) : nk_bool;

    @extern
    func nk_combo_close(ctx : *mut nk_context);

    @extern
    func nk_combo_end(ctx : *mut nk_context);

    @extern
    func nk_handle_ptr(ptr : *mut void) : nk_handle;

    @extern
    func nk_handle_id(id : int) : nk_handle;

    @extern
    func nk_subimage_ptr(ptr : *mut void, w : nk_ushort, h : nk_ushort, region : nk_rect) : nk_image;

    @extern
    func nk_subimage_id(id : int, w : nk_ushort, h : nk_ushort, region : nk_rect) : nk_image;

    @extern
    func nk_subimage_handle(handle : nk_handle, w : nk_ushort, h : nk_ushort, region : nk_rect) : nk_image;

    @extern
    func nk_image_handle(handle : nk_handle) : nk_image;

    @extern
    func nk_image_ptr(ptr : *mut void) : nk_image;

    @extern
    func nk_image_id(id : int) : nk_image;

    @extern
    func nk_image_is_subimage(image : *nk_image) : nk_bool;

    @extern
    func nk_stroke_line(buffer : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, thickness : float, color : nk_color);

    @extern
    func nk_stroke_curve(buffer : *mut nk_command_buffer, ax : float, ay : float, ctrl0x : float, ctrl0y : float, ctrl1x : float, ctrl1y : float, bx : float, by : float, thickness : float, color : nk_color);

    @extern
    func nk_stroke_rect(buffer : *mut nk_command_buffer, rect : nk_rect, rounding : float, thickness : float, color : nk_color);

    @extern
    func nk_stroke_circle(buffer : *mut nk_command_buffer, rect : nk_rect, thickness : float, color : nk_color);

    @extern
    func nk_stroke_arc(buffer : *mut nk_command_buffer, cx : float, cy : float, radius : float, amin : float, amax : float, thickness : float, color : nk_color);

    @extern
    func nk_stroke_triangle(buffer : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, x2 : float, y2 : float, thickness : float, color : nk_color);

    @extern
    func nk_stroke_polyline(buffer : *mut nk_command_buffer, points : *float, point_count : int, thickness : float, color : nk_color);

    @extern
    func nk_stroke_polygon(buffer : *mut nk_command_buffer, points : *float, point_count : int, thickness : float, color : nk_color);

    @extern
    func nk_fill_rect(buffer : *mut nk_command_buffer, rect : nk_rect, rounding : float, color : nk_color);

    @extern
    func nk_fill_rect_multi_color(buffer : *mut nk_command_buffer, rect : nk_rect, left : nk_color, top : nk_color, right : nk_color, bottom : nk_color);

    @extern
    func nk_fill_circle(buffer : *mut nk_command_buffer, rect : nk_rect, color : nk_color);

    @extern
    func nk_fill_arc(buffer : *mut nk_command_buffer, cx : float, cy : float, radius : float, amin : float, amax : float, color : nk_color);

    @extern
    func nk_fill_triangle(buffer : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, x2 : float, y2 : float, color : nk_color);

    @extern
    func nk_fill_polygon(buffer : *mut nk_command_buffer, points : *float, point_count : int, color : nk_color);

    @extern
    func nk_draw_image(buffer : *mut nk_command_buffer, bounds : nk_rect, image : *nk_image, color : nk_color);

    @extern
    func nk_draw_nine_slice(buffer : *mut nk_command_buffer, bounds : nk_rect, slice : *nk_nine_slice, color : nk_color);
}

}
