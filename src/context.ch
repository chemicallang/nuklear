public namespace nuklear {

public struct Context {
    private var handle : *mut nk_context = null
    private var owns_handle : bool = true

    @constructor
    func make(h : *mut nk_context, owns_handle : bool = true) {
        return Context { handle : h, owns_handle : owns_handle }
    }

    public func new() : Context {
        return Context.make(ffi::nk_allocate_context(), true)
    }

    public func from_handle(handle : *mut nk_context, owns_handle : bool = false) : Context {
        return Context.make(handle, owns_handle)
    }

    public func raw(&self) : *mut nk_context {
        return handle
    }

    public func is_valid(&self) : bool {
        return handle != null
    }

    public func init_default(&mut self, font : *nk_user_font = null) : bool {
        return ffi::nk_init_default(handle, font) != 0
    }

    public func init_with_default_font(&mut self) : bool {
        return ffi::nk_init_with_default_font(handle) != 0
    }

    public func default_font(&self) : *nk_user_font {
        return ffi::nk_get_default_font()
    }

    public func style_set_font(&mut self, font : *nk_user_font) {
        ffi::nk_style_set_font(handle, font)
    }

    public func init_fixed(&mut self, memory : *mut void, size : nk_size, font : *nk_user_font = null) : bool {
        return ffi::nk_init_fixed(handle, memory, size, font) != 0
    }

    public func init_custom(&mut self, commands : *mut nk_buffer, pool : *mut nk_buffer, font : *nk_user_font = null) : bool {
        return ffi::nk_init_custom(handle, commands, pool, font) != 0
    }

    public func clear(&mut self) {
        ffi::nk_clear(handle)
    }

    public func input_begin(&mut self) {
        ffi::nk_input_begin(handle)
    }

    public func input_end(&mut self) {
        ffi::nk_input_end(handle)
    }

    public func input_motion(&mut self, x : int, y : int) {
        ffi::nk_input_motion(handle, x, y)
    }

    public func input_key(&mut self, key : Key, down : bool) {
        ffi::nk_input_key(handle, key as int, if(down) 1 else 0)
    }

    public func input_button(&mut self, id : ButtonId, x : int, y : int, down : bool) {
        ffi::nk_input_button(handle, id as int, x, y, if(down) 1 else 0)
    }

    public func input_scroll(&mut self, val : Vec2) {
        ffi::nk_input_scroll(handle, val.to_ffi())
    }

    public func input_char(&mut self, c : char) {
        ffi::nk_input_char(handle, c)
    }

    public func input_unicode(&mut self, rune : u32) {
        ffi::nk_input_unicode(handle, rune)
    }

    public func begin(&mut self, title : std::string_view, bounds : Rect, flags : int) : bool {
        return ffi::nk_begin(handle, title.data(), bounds.to_ffi(), flags as nk_flags) != 0
    }

    public func begin_titled(&mut self, name : std::string_view, title : std::string_view, bounds : Rect, flags : int) : bool {
        return ffi::nk_begin_titled(handle, name.data(), title.data(), bounds.to_ffi(), flags as nk_flags) != 0
    }

    public func end(&mut self) {
        ffi::nk_end(handle)
    }

    public func window_bounds(&self) : Rect {
        return Rect.from_ffi(ffi::nk_window_get_bounds(handle))
    }

    public func window_position(&self) : Vec2 {
        return Vec2.from_ffi(ffi::nk_window_get_position(handle))
    }

    public func window_size(&self) : Vec2 {
        return Vec2.from_ffi(ffi::nk_window_get_size(handle))
    }

    public func window_content_region(&self) : Rect {
        return Rect.from_ffi(ffi::nk_window_get_content_region(handle))
    }

    public func window_content_region_min(&self) : Vec2 {
        return Vec2.from_ffi(ffi::nk_window_get_content_region_min(handle))
    }

    public func window_content_region_max(&self) : Vec2 {
        return Vec2.from_ffi(ffi::nk_window_get_content_region_max(handle))
    }

    public func window_content_region_size(&self) : Vec2 {
        return Vec2.from_ffi(ffi::nk_window_get_content_region_size(handle))
    }

    public func window_has_focus(&self) : bool {
        return ffi::nk_window_has_focus(handle) != 0
    }

    public func window_is_hovered(&self) : bool {
        return ffi::nk_window_is_hovered(handle) != 0
    }

    public func window_is_any_hovered(&self) : bool {
        return ffi::nk_window_is_any_hovered(handle) != 0
    }

    public func item_is_any_active(&self) : bool {
        return ffi::nk_item_is_any_active(handle) != 0
    }

    public func window_get_scroll(&self) : Scroll {
        var x = 0u
        var y = 0u
        ffi::nk_window_get_scroll(handle, &mut x, &mut y)
        return Scroll.make(x, y)
    }

    public func window_set_bounds(&mut self, name : std::string_view, bounds : Rect) {
        ffi::nk_window_set_bounds(handle, name.data(), bounds.to_ffi())
    }

    public func window_set_position(&mut self, name : std::string_view, position : Vec2) {
        ffi::nk_window_set_position(handle, name.data(), position.to_ffi())
    }

    public func window_set_size(&mut self, name : std::string_view, size : Vec2) {
        ffi::nk_window_set_size(handle, name.data(), size.to_ffi())
    }

    public func window_set_focus(&mut self, name : std::string_view) {
        ffi::nk_window_set_focus(handle, name.data())
    }

    public func window_set_scroll(&mut self, x : uint, y : uint) {
        ffi::nk_window_set_scroll(handle, x, y)
    }

    public func window_close(&mut self, name : std::string_view) {
        ffi::nk_window_close(handle, name.data())
    }

    public func window_collapse(&mut self, name : std::string_view, state : CollapseState) {
        ffi::nk_window_collapse(handle, name.data(), state as int)
    }

    public func window_show(&mut self, name : std::string_view, state : ShowState) {
        ffi::nk_window_show(handle, name.data(), state as int)
    }

    public func rule_horizontal(&mut self, color : Color, rounding : bool = false) {
        ffi::nk_rule_horizontal(handle, color.to_ffi(), if(rounding) 1 else 0)
    }

    public func layout_set_min_row_height(&mut self, height : float) {
        ffi::nk_layout_set_min_row_height(handle, height)
    }

    public func layout_reset_min_row_height(&mut self) {
        ffi::nk_layout_reset_min_row_height(handle)
    }

    public func layout_widget_bounds(&self) : Rect {
        return Rect.from_ffi(ffi::nk_layout_widget_bounds(handle))
    }

    public func layout_ratio_from_pixel(&self, width : float) : float {
        return ffi::nk_layout_ratio_from_pixel(handle, width)
    }

    public func layout_row_dynamic(&mut self, height : float, cols : int) {
        ffi::nk_layout_row_dynamic(handle, height, cols)
    }

    public func layout_row_static(&mut self, height : float, item_width : int, cols : int) {
        ffi::nk_layout_row_static(handle, height, item_width, cols)
    }

    public func layout_row_begin(&mut self, format : LayoutFormat, height : float, cols : int) {
        ffi::nk_layout_row_begin(handle, format as int, height, cols)
    }

    public func layout_row_push(&mut self, value : float) {
        ffi::nk_layout_row_push(handle, value)
    }

    public func layout_row_end(&mut self) {
        ffi::nk_layout_row_end(handle)
    }

    public func layout_row_template_begin(&mut self, height : float) {
        ffi::nk_layout_row_template_begin(handle, height)
    }

    public func layout_row_template_push_dynamic(&mut self) {
        ffi::nk_layout_row_template_push_dynamic(handle)
    }

    public func layout_row_template_push_variable(&mut self, min_width : float) {
        ffi::nk_layout_row_template_push_variable(handle, min_width)
    }

    public func layout_row_template_push_static(&mut self, width : float) {
        ffi::nk_layout_row_template_push_static(handle, width)
    }

    public func layout_row_template_end(&mut self) {
        ffi::nk_layout_row_template_end(handle)
    }

    public func layout_space_begin(&mut self, format : LayoutFormat, height : float, widget_count : int) {
        ffi::nk_layout_space_begin(handle, format as int, height, widget_count)
    }

    public func layout_space_push(&mut self, bounds : Rect) {
        ffi::nk_layout_space_push(handle, bounds.to_ffi())
    }

    public func layout_space_end(&mut self) {
        ffi::nk_layout_space_end(handle)
    }

    public func layout_space_bounds(&self) : Rect {
        return Rect.from_ffi(ffi::nk_layout_space_bounds(handle))
    }

    public func layout_space_to_screen(&self, value : Vec2) : Vec2 {
        return Vec2.from_ffi(ffi::nk_layout_space_to_screen(handle, value.to_ffi()))
    }

    public func layout_space_to_local(&self, value : Vec2) : Vec2 {
        return Vec2.from_ffi(ffi::nk_layout_space_to_local(handle, value.to_ffi()))
    }

    public func layout_space_rect_to_screen(&self, value : Rect) : Rect {
        return Rect.from_ffi(ffi::nk_layout_space_rect_to_screen(handle, value.to_ffi()))
    }

    public func layout_space_rect_to_local(&self, value : Rect) : Rect {
        return Rect.from_ffi(ffi::nk_layout_space_rect_to_local(handle, value.to_ffi()))
    }

    public func spacer(&mut self) {
        ffi::nk_spacer(handle)
    }

    public func spacing(&mut self, cols : int) {
        ffi::nk_spacing(handle, cols)
    }

    public func widget_disable_begin(&mut self) {
        ffi::nk_widget_disable_begin(handle)
    }

    public func widget_disable_end(&mut self) {
        ffi::nk_widget_disable_end(handle)
    }

    public func text(&mut self, text : std::string_view, align : int) {
        ffi::nk_text(handle, text.data(), text.size() as int, align as nk_flags)
    }

    public func text_colored(&mut self, text : std::string_view, align : int, color : Color) {
        ffi::nk_text_colored(handle, text.data(), text.size() as int, align as nk_flags, color.to_ffi())
    }

    public func text_wrap(&mut self, text : std::string_view) {
        ffi::nk_text_wrap(handle, text.data(), text.size() as int)
    }

    public func text_wrap_colored(&mut self, text : std::string_view, color : Color) {
        ffi::nk_text_wrap_colored(handle, text.data(), text.size() as int, color.to_ffi())
    }

    public func label(&mut self, text : std::string_view, align : TextAlignment = TextAlignment.LEFT) {
        ffi::nk_label(handle, text.data(), align as nk_flags)
    }

    public func label_colored(&mut self, text : std::string_view, align : TextAlignment, color : Color) {
        ffi::nk_label_colored(handle, text.data(), align as nk_flags, color.to_ffi())
    }

    public func label_wrap(&mut self, text : std::string_view) {
        ffi::nk_label_wrap(handle, text.data())
    }

    public func label_colored_wrap(&mut self, text : std::string_view, color : Color) {
        ffi::nk_label_colored_wrap(handle, text.data(), color.to_ffi())
    }

    public func image(&mut self, image : Image) {
        ffi::nk_image(handle, image.raw)
    }

    public func image_color(&mut self, image : Image, color : Color) {
        ffi::nk_image_color(handle, image.raw, color.to_ffi())
    }

    public func value_bool(&mut self, prefix : std::string_view, value : bool) {
        ffi::nk_value_bool(handle, prefix.data(), if(value) 1 else 0)
    }

    public func value_int(&mut self, prefix : std::string_view, value : int) {
        ffi::nk_value_int(handle, prefix.data(), value)
    }

    public func value_uint(&mut self, prefix : std::string_view, value : uint) {
        ffi::nk_value_uint(handle, prefix.data(), value)
    }

    public func value_float(&mut self, prefix : std::string_view, value : float) {
        ffi::nk_value_float(handle, prefix.data(), value)
    }

    public func value_color_byte(&mut self, prefix : std::string_view, value : Color) {
        ffi::nk_value_color_byte(handle, prefix.data(), value.to_ffi())
    }

    public func value_color_hex(&mut self, prefix : std::string_view, value : Color) {
        ffi::nk_value_color_hex(handle, prefix.data(), value.to_ffi())
    }

    public func button_text(&mut self, title : std::string_view) : bool {
        return ffi::nk_button_text(handle, title.data(), title.size() as int) != 0
    }

    public func button_label(&mut self, title : std::string_view) : bool {
        return ffi::nk_button_label(handle, title.data()) != 0
    }

    public func button_color(&mut self, color : Color) : bool {
        return ffi::nk_button_color(handle, color.to_ffi()) != 0
    }

    public func button_symbol(&mut self, symbol : SymbolType) : bool {
        return ffi::nk_button_symbol(handle, symbol as int) != 0
    }

    public func button_image(&mut self, image : Image) : bool {
        return ffi::nk_button_image(handle, image.raw) != 0
    }

    public func button_symbol_label(&mut self, symbol : SymbolType, title : std::string_view, align : TextAlignment = TextAlignment.LEFT) : bool {
        return ffi::nk_button_symbol_label(handle, symbol as int, title.data(), align as nk_flags) != 0
    }

    public func button_image_label(&mut self, image : Image, title : std::string_view, align : TextAlignment = TextAlignment.LEFT) : bool {
        return ffi::nk_button_image_label(handle, image.raw, title.data(), align as nk_flags) != 0
    }

    public func button_set_behavior(&mut self, behavior : ButtonBehavior) {
        ffi::nk_button_set_behavior(handle, behavior as int)
    }

    public func button_push_behavior(&mut self, behavior : ButtonBehavior) : bool {
        return ffi::nk_button_push_behavior(handle, behavior as int) != 0
    }

    public func button_pop_behavior(&mut self) : bool {
        return ffi::nk_button_pop_behavior(handle) != 0
    }

    public func check_label(&mut self, label : std::string_view, active : bool) : bool {
        return ffi::nk_check_label(handle, label.data(), if(active) 1 else 0) != 0
    }

    public func checkbox_label(&mut self, label : std::string_view, active : *mut nk_bool) : bool {
        return ffi::nk_checkbox_label(handle, label.data(), active) != 0
    }

    public func option_label(&mut self, label : std::string_view, active : bool) : bool {
        return ffi::nk_option_label(handle, label.data(), if(active) 1 else 0) != 0
    }

    public func radio_label(&mut self, label : std::string_view, active : *mut nk_bool) : bool {
        return ffi::nk_radio_label(handle, label.data(), active) != 0
    }

    public func selectable_label(&mut self, title : std::string_view, align : TextAlignment, value : *mut nk_bool) : bool {
        return ffi::nk_selectable_label(handle, title.data(), align as nk_flags, value) != 0
    }

    public func slider_float(&mut self, min_value : float, value : *mut float, max_value : float, step : float) : bool {
        return ffi::nk_slider_float(handle, min_value, value, max_value, step) != 0
    }

    public func slide_float(&mut self, min_value : float, value : float, max_value : float, step : float) : float {
        return ffi::nk_slide_float(handle, min_value, value, max_value, step)
    }

    public func slider_int(&mut self, min_value : int, value : *mut int, max_value : int, step : int) : bool {
        return ffi::nk_slider_int(handle, min_value, value, max_value, step) != 0
    }

    public func progress(&mut self, current : *mut nk_size, max_value : nk_size, modifiable : bool) : bool {
        return ffi::nk_progress(handle, current, max_value, if(modifiable) 1 else 0) != 0
    }

    public func property_int(&mut self, name : std::string_view, min_value : int, value : *mut int, max_value : int, step : int, inc_per_pixel : float) : bool {
        return ffi::nk_property_int(handle, name.data(), min_value, value, max_value, step, inc_per_pixel) != 0
    }

    public func property_float(&mut self, name : std::string_view, min_value : float, value : *mut float, max_value : float, step : float, inc_per_pixel : float) : bool {
        return ffi::nk_property_float(handle, name.data(), min_value, value, max_value, step, inc_per_pixel) != 0
    }

    public func property_double(&mut self, name : std::string_view, min_value : double, value : *mut double, max_value : double, step : double, inc_per_pixel : float) : bool {
        return ffi::nk_property_double(handle, name.data(), min_value, value, max_value, step, inc_per_pixel) != 0
    }

    public func group_begin(&mut self, title : std::string_view, flags : int = 0) : bool {
        return ffi::nk_group_begin(handle, title.data(), flags as nk_flags) != 0
    }

    public func group_begin_titled(&mut self, name : std::string_view, title : std::string_view, flags : int = 0) : bool {
        return ffi::nk_group_begin_titled(handle, name.data(), title.data(), flags as nk_flags) != 0
    }

    public func group_end(&mut self) {
        ffi::nk_group_end(handle)
    }

    public func tree_push(&mut self, type : TreeType, title : std::string_view, state : CollapseState = CollapseState.MINIMIZED) : bool {
        return ffi::nk_tree_push_hashed(handle, type as int, title.data(), state as int, title.data(), title.size() as int, 0) != 0
    }

    public func tree_image_push(&mut self, type : TreeType, image : Image, title : std::string_view, state : CollapseState = CollapseState.MINIMIZED) : bool {
        return ffi::nk_tree_image_push_hashed(handle, type as int, image.raw, title.data(), state as int, title.data(), title.size() as int, 0) != 0
    }

    public func tree_pop(&mut self) {
        ffi::nk_tree_pop(handle)
    }

    public func popup_begin(&mut self, type : PopupType, title : std::string_view, flags : int, bounds : Rect) : bool {
        return ffi::nk_popup_begin(handle, type as int, title.data(), flags as nk_flags, bounds.to_ffi()) != 0
    }

    public func popup_close(&mut self) {
        ffi::nk_popup_close(handle)
    }

    public func popup_end(&mut self) {
        ffi::nk_popup_end(handle)
    }

    public func combo_begin_label(&mut self, selected : std::string_view, size : Vec2) : bool {
        return ffi::nk_combo_begin_label(handle, selected.data(), size.to_ffi()) != 0
    }

    public func combo_begin_color(&mut self, color : Color, size : Vec2) : bool {
        return ffi::nk_combo_begin_color(handle, color.to_ffi(), size.to_ffi()) != 0
    }

    public func combo_begin_symbol(&mut self, symbol : SymbolType, size : Vec2) : bool {
        return ffi::nk_combo_begin_symbol(handle, symbol as int, size.to_ffi()) != 0
    }

    public func combo_begin_image(&mut self, image : Image, size : Vec2) : bool {
        return ffi::nk_combo_begin_image(handle, image.raw, size.to_ffi()) != 0
    }

    public func combo_item_label(&mut self, label : std::string_view, align : TextAlignment = TextAlignment.LEFT) : bool {
        return ffi::nk_combo_item_label(handle, label.data(), align as nk_flags) != 0
    }

    public func combo_end(&mut self) {
        ffi::nk_combo_end(handle)
    }

    public func contextual_begin(&mut self, flags : int, size : Vec2, trigger_bounds : Rect) : bool {
        return ffi::nk_contextual_begin(handle, flags as nk_flags, size.to_ffi(), trigger_bounds.to_ffi()) != 0
    }

    public func contextual_item_label(&mut self, label : std::string_view, align : TextAlignment = TextAlignment.LEFT) : bool {
        return ffi::nk_contextual_item_label(handle, label.data(), align as nk_flags) != 0
    }

    public func contextual_end(&mut self) {
        ffi::nk_contextual_end(handle)
    }

    public func contextual_close(&mut self) {
        ffi::nk_contextual_close(handle)
    }

    public func tooltip_begin(&mut self, width : float) : bool {
        return ffi::nk_tooltip_begin(handle, width) != 0
    }

    public func tooltip_begin_offset(&mut self, width : float, position : TooltipPosition, offset : Vec2) : bool {
        return ffi::nk_tooltip_begin_offset(handle, width, position as int, offset.to_ffi()) != 0
    }

    public func tooltip_offset(&mut self, text : std::string_view, position : TooltipPosition, offset : Vec2) {
        ffi::nk_tooltip_offset(handle, text.data(), position as int, offset.to_ffi())
    }

    public func tooltip_end(&mut self) {
        ffi::nk_tooltip_end(handle)
    }

    public func menu_begin_label(&mut self, title : std::string_view, align : TextAlignment, size : Vec2) : bool {
        return ffi::nk_menu_begin_label(handle, title.data(), align as nk_flags, size.to_ffi()) != 0
    }

    public func menu_item_label(&mut self, title : std::string_view, align : TextAlignment = TextAlignment.LEFT) : bool {
        return ffi::nk_menu_item_label(handle, title.data(), align as nk_flags) != 0
    }

    public func menu_end(&mut self) {
        ffi::nk_menu_end(handle)
    }

    public func chart_begin(&mut self, type : ChartType, count : int, min_value : float, max_value : float) : bool {
        return ffi::nk_chart_begin(handle, type as int, count, min_value, max_value) != 0
    }

    public func chart_begin_colored(&mut self, type : ChartType, color : Color, highlight : Color, count : int, min_value : float, max_value : float) : bool {
        return ffi::nk_chart_begin_colored(handle, type as int, color.to_ffi(), highlight.to_ffi(), count, min_value, max_value) != 0
    }

    public func chart_add_slot(&mut self, type : ChartType, count : int, min_value : float, max_value : float) {
        ffi::nk_chart_add_slot(handle, type as int, count, min_value, max_value)
    }

    public func chart_push(&mut self, value : float) : int {
        return ffi::nk_chart_push(handle, value) as int
    }

    public func chart_end(&mut self) {
        ffi::nk_chart_end(handle)
    }

    public func color_picker(&mut self, color : Colorf, format : ColorFormat = ColorFormat.RGBA) : Colorf {
        return Colorf.from_ffi(ffi::nk_color_picker(handle, color.to_ffi(), format as int))
    }

    public func get_canvas(&mut self) : *mut nk_command_buffer {
        return ffi::nk_window_get_canvas(handle)
    }

    public func stroke_line(&mut self, canvas : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, thickness : float, color : Color) {
        ffi::nk_stroke_line(canvas, x0, y0, x1, y1, thickness, color.to_ffi())
    }

    public func stroke_rect(&mut self, canvas : *mut nk_command_buffer, rect : Rect, rounding : float, thickness : float, color : Color) {
        ffi::nk_stroke_rect(canvas, rect.to_ffi(), rounding, thickness, color.to_ffi())
    }

    public func stroke_circle(&mut self, canvas : *mut nk_command_buffer, rect : Rect, thickness : float, color : Color) {
        ffi::nk_stroke_circle(canvas, rect.to_ffi(), thickness, color.to_ffi())
    }

    public func fill_rect(&mut self, canvas : *mut nk_command_buffer, rect : Rect, rounding : float, color : Color) {
        ffi::nk_fill_rect(canvas, rect.to_ffi(), rounding, color.to_ffi())
    }

    public func fill_rect_multi_color(&mut self, canvas : *mut nk_command_buffer, rect : Rect, left : Color, top : Color, right : Color, bottom : Color) {
        ffi::nk_fill_rect_multi_color(canvas, rect.to_ffi(), left.to_ffi(), top.to_ffi(), right.to_ffi(), bottom.to_ffi())
    }

    public func fill_circle(&mut self, canvas : *mut nk_command_buffer, rect : Rect, color : Color) {
        ffi::nk_fill_circle(canvas, rect.to_ffi(), color.to_ffi())
    }

    public func fill_triangle(&mut self, canvas : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, x2 : float, y2 : float, color : Color) {
        ffi::nk_fill_triangle(canvas, x0, y0, x1, y1, x2, y2, color.to_ffi())
    }

    public func draw_image(&mut self, canvas : *mut nk_command_buffer, bounds : Rect, image : Image, color : Color) {
        var raw = image.raw
        ffi::nk_draw_image(canvas, bounds.to_ffi(), &mut raw, color.to_ffi())
    }

    @delete
    func delete(&mut self) {
        if(handle != null) {
            if(owns_handle) {
                ffi::nk_free_context(handle)
            } else {
                ffi::nk_free(handle)
            }
            handle = null
        }
    }
}

}
