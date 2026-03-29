public namespace nuklear {

public struct Rect {
    public var x : float
    public var y : float
    public var w : float
    public var h : float

    @constructor
    func make(x : float, y : float, w : float, h : float) {
        return Rect { x : x, y : y, w : w, h : h }
    }

    @constructor
    func from_ffi(value : nk_rect) {
        return Rect { x : value.x, y : value.y, w : value.w, h : value.h }
    }

    func to_ffi(&self) : nk_rect {
        return nk_rect { x : self.x, y : self.y, w : self.w, h : self.h }
    }
}

public struct Color {
    public var r : u8
    public var g : u8
    public var b : u8
    public var a : u8

    @constructor
    func make(r : u8, g : u8, b : u8, a : u8 = 255) {
        return Color { r : r, g : g, b : b, a : a }
    }

    @constructor
    func from_ffi(value : nk_color) {
        return Color { r : value.r, g : value.g, b : value.b, a : value.a }
    }

    func to_ffi(&self) : nk_color {
        return nk_color { r : self.r, g : self.g, b : self.b, a : self.a }
    }
}

public struct Colorf {
    public var r : float
    public var g : float
    public var b : float
    public var a : float

    @constructor
    func make(r : float, g : float, b : float, a : float = 1f) {
        return Colorf { r : r, g : g, b : b, a : a }
    }

    @constructor
    func from_ffi(value : nk_colorf) {
        return Colorf { r : value.r, g : value.g, b : value.b, a : value.a }
    }

    func to_ffi(&self) : nk_colorf {
        return nk_colorf { r : self.r, g : self.g, b : self.b, a : self.a }
    }
}

public struct Vec2 {
    public var x : float
    public var y : float

    @constructor
    func make(x : float, y : float) {
        return Vec2 { x : x, y : y }
    }

    @constructor
    func from_ffi(value : nk_vec2) {
        return Vec2 { x : value.x, y : value.y }
    }

    func to_ffi(&self) : nk_vec2 {
        return nk_vec2 { x : self.x, y : self.y }
    }
}

public struct Scroll {
    public var x : uint
    public var y : uint

    @constructor
    func make(x : uint = 0u, y : uint = 0u) {
        return Scroll { x : x, y : y }
    }

    @constructor
    func from_ffi(value : nk_scroll) {
        return Scroll { x : value.x, y : value.y }
    }

    func to_ffi(&self) : nk_scroll {
        return nk_scroll { x : self.x, y : self.y }
    }
}

public struct Handle {
    public var raw : nk_handle

    @constructor
    func from_ptr(ptr : *mut void) {
        return Handle { raw : ffi::nk_handle_ptr(ptr) }
    }

    @constructor
    func from_id(id : int) {
        return Handle { raw : ffi::nk_handle_id(id) }
    }
}

public struct Image {
    public var raw : nk_image

    @constructor
    func from_ptr(ptr : *mut void) {
        return Image { raw : ffi::nk_image_ptr(ptr) }
    }

    @constructor
    func from_id(id : int) {
        return Image { raw : ffi::nk_image_id(id) }
    }

    @constructor
    func from_handle(handle : Handle) {
        return Image { raw : ffi::nk_image_handle(handle.raw) }
    }

    @constructor
    func subimage_ptr(ptr : *mut void, width : ushort, height : ushort, region : Rect) {
        return Image { raw : ffi::nk_subimage_ptr(ptr, width, height, region.to_ffi()) }
    }

    @constructor
    func subimage_id(id : int, width : ushort, height : ushort, region : Rect) {
        return Image { raw : ffi::nk_subimage_id(id, width, height, region.to_ffi()) }
    }

    @constructor
    func subimage_handle(handle : Handle, width : ushort, height : ushort, region : Rect) {
        return Image { raw : ffi::nk_subimage_handle(handle.raw, width, height, region.to_ffi()) }
    }

    func is_subimage(&self) : bool {
        var copy = raw
        return ffi::nk_image_is_subimage(&copy) != 0
    }
}

}
