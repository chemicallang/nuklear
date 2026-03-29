using std::Result;

public namespace nuklear {

public struct Context {
    private var handle : *mut nk_context = null;

    @constructor
    func make(h : *mut nk_context) {
        return Context { handle : h }
    }

    public func new() : Context {
        return Context.make(ffi::nk_allocate_context())
    }

    public func init_default(&mut self, font : *nk_user_font) : bool {
        return ffi::nk_init_default(self.handle, font)
    }

    public func init_with_default_font(&mut self) {
        ffi::nk_init_with_default_font(self.handle)
    }

    public func init_fixed(&mut self, memory : *mut void, size : size_t, font : *nk_user_font) : bool {
        return ffi::nk_init_fixed(self.handle, memory, size, font)
    }

    public func clear(&mut self) {
        ffi::nk_clear(self.handle)
    }

    // Input
    public func input_begin(&mut self) {
        ffi::nk_input_begin(self.handle)
    }

    public func input_end(&mut self) {
        ffi::nk_input_end(self.handle)
    }

    public func input_motion(&mut self, x : int, y : int) {
        ffi::nk_input_motion(self.handle, x, y)
    }

    public func input_key(&mut self, key : Key, down : bool) {
        ffi::nk_input_key(self.handle, key as int, down)
    }

    public func input_button(&mut self, id : ButtonId, x : int, y : int, down : bool) {
        ffi::nk_input_button(self.handle, id as int, x, y, down)
    }

    public func input_scroll(&mut self, val : Vec2) {
        ffi::nk_input_scroll(self.handle, val.to_ffi())
    }

    public func input_char(&mut self, c : char) {
        ffi::nk_input_char(self.handle, c)
    }

    public func input_unicode(&mut self, rune : u32) {
        ffi::nk_input_unicode(self.handle, rune)
    }

    // Window Management
    public func begin(&mut self, title : *char, bounds : Rect, flags : int) : bool {
        return ffi::nk_begin(self.handle, title, bounds.to_ffi(), flags as nk_flags)
    }

    public func end(&mut self) {
        ffi::nk_end(self.handle)
    }

    // Layout
    public func layout_row_dynamic(&mut self, height : float, cols : int) {
        ffi::nk_layout_row_dynamic(self.handle, height, cols)
    }

    public func layout_row_static(&mut self, height : float, item_width : int, cols : int) {
        ffi::nk_layout_row_static(self.handle, height, item_width, cols)
    }

    public func layout_row_begin(&mut self, format : LayoutFormat, height : float, cols : int) {
        ffi::nk_layout_row_begin(self.handle, format as int, height, cols)
    }

    public func layout_row_push(&mut self, value : float) {
        ffi::nk_layout_row_push(self.handle, value)
    }

    public func layout_row_end(&mut self) {
        ffi::nk_layout_row_end(self.handle)
    }

    // Widgets
    public func button_label(&mut self, title : std::string_view) : bool {
        return ffi::nk_button_label(self.handle, title.data())
    }

    public func button_color(&mut self, c : Color) : bool {
        return ffi::nk_button_color(self.handle, c.to_ffi())
    }

    public func label(&mut self, text : std::string_view, align : TextAlignment) {
        ffi::nk_label(self.handle, text.data(), align as nk_flags)
    }

    public func label_colored(&mut self, text : std::string_view, align : TextAlignment, c : Color) {
        ffi::nk_label_colored(self.handle, text.data(), align as nk_flags, c.to_ffi())
    }

    public func slider_float(&mut self, min : float, val : *mut float, max : float, step : float) : bool {
        return ffi::nk_slider_float(self.handle, min, val, max, step)
    }

    public func checkbox_label(&mut self, label : std::string_view, active : *mut bool) : bool {
        return ffi::nk_checkbox_label(self.handle, label.data(), active)
    }

    public func option_label(&mut self, label : std::string_view, is_active : bool) : bool {
        return ffi::nk_option_label(self.handle, label.data(), is_active)
    }

    public func property_int(&mut self, name : std::string_view, min : int, val : *mut int, max : int, step : int, inc_per_pixel : float) {
        ffi::nk_property_int(self.handle, name.data(), min, val, max, step, inc_per_pixel)
    }

    public func property_float(&mut self, name : std::string_view, min : float, val : *mut float, max : float, step : float, inc_per_pixel : float) {
        ffi::nk_property_float(self.handle, name.data(), min, val, max, step, inc_per_pixel)
    }

    // Groups & Trees
    public func group_begin(&mut self, title : std::string_view, flags : WindowFlag) : bool {
        return ffi::nk_group_begin(self.handle, title.data(), flags as nk_flags)
    }

    public func group_end(&mut self) {
        ffi::nk_group_end(self.handle)
    }

    public func tree_push(&mut self, type : int, title : std::string_view, state : int) : bool {
        return ffi::nk_tree_push_hashed(self.handle, type, title.data(), state, title.data(), title.size() as int, 0)
    }

    public func tree_pop(&mut self) {
        ffi::nk_tree_pop(self.handle)
    }

    // Popups
    public func popup_begin(&mut self, type : int, title : std::string_view, flags : int, bounds : Rect) : bool {
        return ffi::nk_popup_begin(self.handle, type, title.data(), flags as nk_flags, bounds.to_ffi())
    }

    public func popup_close(&mut self) {
        ffi::nk_popup_close(self.handle)
    }

    public func popup_end(&mut self) {
        ffi::nk_popup_end(self.handle)
    }

    // Comboboxes
    public func combo_begin_label(&mut self, selected : std::string_view, size : Vec2) : bool {
        return ffi::nk_combo_begin_label(self.handle, selected.data(), size.to_ffi())
    }

    public func combo_end(&mut self) {
        ffi::nk_combo_end(self.handle)
    }

    // Drawing
    public func get_canvas(&mut self) : *mut nk_command_buffer {
        return ffi::nk_window_get_canvas(self.handle)
    }

    public func stroke_line(&mut self, canvas : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, thickness : float, c : Color) {
        ffi::nk_stroke_line(canvas, x0, y0, x1, y1, thickness, c.to_ffi())
    }

    public func stroke_rect(&mut self, canvas : *mut nk_command_buffer, r : Rect, rounding : float, thickness : float, c : Color) {
        ffi::nk_stroke_rect(canvas, r.to_ffi(), rounding, thickness, c.to_ffi())
    }

    public func fill_rect(&mut self, canvas : *mut nk_command_buffer, r : Rect, rounding : float, c : Color) {
        ffi::nk_fill_rect(canvas, r.to_ffi(), rounding, c.to_ffi())
    }

    public func fill_circle(&mut self, canvas : *mut nk_command_buffer, r : Rect, c : Color) {
        ffi::nk_fill_circle(canvas, r.to_ffi(), c.to_ffi())
    }

    public func fill_triangle(&mut self, canvas : *mut nk_command_buffer, x0 : float, y0 : float, x1 : float, y1 : float, x2 : float, y2 : float, c : Color) {
        ffi::nk_fill_triangle(canvas, x0, y0, x1, y1, x2, y2, c.to_ffi())
    }

    @delete
    func delete(&mut self) {
        if(self.handle != null) {
            ffi::nk_free(self.handle);
            self.handle = null;
        }
    }
}

}
