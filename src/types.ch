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

    func to_ffi(&self) : nk_color {
        return nk_color { r : self.r, g : self.g, b : self.b, a : self.a }
    }
}

public struct Vec2 {
    public var x : float
    public var y : float

    @constructor
    func make(x : float, y : float) {
        return Vec2 { x : x, y : y }
    }

    func to_ffi(&self) : nk_vec2 {
        return nk_vec2 { x : self.x, y : self.y }
    }
}

}
