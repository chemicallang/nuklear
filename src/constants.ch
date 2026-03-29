public namespace nuklear {

public enum WindowFlag {
    BORDER           = (1 << 0),
    MOVABLE          = (1 << 1),
    SCALABLE         = (1 << 2),
    CLOSABLE         = (1 << 3),
    MINIMIZABLE      = (1 << 4),
    NO_SCROLLBAR     = (1 << 5),
    TITLE            = (1 << 6),
    SCROLL_AUTO_HIDE = (1 << 7),
    BACKGROUND       = (1 << 8),
    SCALE_LEFT       = (1 << 9),
    NO_INPUT         = (1 << 10)
}

public enum TextAlignment {
    LEFT     = (1 << 0),
    CENTERED = (1 << 1),
    RIGHT    = (1 << 2),
    TOP      = (1 << 3),
    MIDDLE   = (1 << 4),
    BOTTOM   = (1 << 5)
}

public enum Key {
    NONE,
    SHIFT,
    CTRL,
    DEL,
    ENTER,
    TAB,
    BACKSPACE,
    COPY,
    CUT,
    PASTE,
    UP,
    DOWN,
    RIGHT,
    LEFT
}

public enum ButtonId {
    LEFT,
    RIGHT,
    MIDDLE,
    MAX
}

public enum LayoutFormat {
    DYNAMIC,
    STATIC
}

}
