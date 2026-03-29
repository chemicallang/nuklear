public namespace nuklear {

public enum Heading {
    UP,
    RIGHT,
    DOWN,
    LEFT
}

public enum ButtonBehavior {
    DEFAULT,
    REPEATER
}

public enum Modify {
    FIXED,
    MODIFIABLE
}

public enum Orientation {
    VERTICAL,
    HORIZONTAL
}

public enum CollapseState {
    MINIMIZED,
    MAXIMIZED
}

public enum ShowState {
    HIDDEN,
    SHOWN
}

public enum ChartType {
    LINES,
    COLUMN,
    MAX
}

public enum ChartEvent {
    HOVERING = 0x01,
    CLICKED = 0x02
}

public enum ColorFormat {
    RGB,
    RGBA
}

public enum PopupType {
    STATIC,
    DYNAMIC
}

public enum LayoutFormat {
    DYNAMIC,
    STATIC
}

public enum TreeType {
    NODE,
    TAB
}

public enum TooltipPosition {
    TOP_LEFT,
    TOP_CENTER,
    TOP_RIGHT,
    MIDDLE_LEFT,
    MIDDLE_CENTER,
    MIDDLE_RIGHT,
    BOTTOM_LEFT,
    BOTTOM_CENTER,
    BOTTOM_RIGHT
}

public enum SymbolType {
    NONE,
    X,
    UNDERSCORE,
    CIRCLE_SOLID,
    CIRCLE_OUTLINE,
    RECT_SOLID,
    RECT_OUTLINE,
    TRIANGLE_UP,
    TRIANGLE_DOWN,
    TRIANGLE_LEFT,
    TRIANGLE_RIGHT,
    PLUS,
    MINUS,
    TRIANGLE_UP_OUTLINE,
    TRIANGLE_DOWN_OUTLINE,
    TRIANGLE_LEFT_OUTLINE,
    TRIANGLE_RIGHT_OUTLINE,
    MAX
}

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

public enum WidgetAlign {
    LEFT     = 0x01,
    CENTERED = 0x02,
    RIGHT    = 0x04,
    TOP      = 0x08,
    MIDDLE   = 0x10,
    BOTTOM   = 0x20
}

public enum TextAlignment {
    LEFT     = 0x01 | 0x10,
    CENTERED = 0x02 | 0x10,
    RIGHT    = 0x04 | 0x10
}

public enum WidgetLayoutState {
    INVALID,
    VALID,
    ROM,
    DISABLED
}

public enum WidgetState {
    MODIFIED  = (1 << 1),
    INACTIVE  = (1 << 2),
    ENTERED   = (1 << 3),
    HOVER     = (1 << 4),
    ACTIVED   = (1 << 5),
    LEFT      = (1 << 6),
    HOVERED   = (1 << 7),
    ACTIVE    = (1 << 8)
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
    LEFT,
    RIGHT,
    TEXT_INSERT_MODE,
    TEXT_REPLACE_MODE,
    TEXT_RESET_MODE,
    TEXT_LINE_START,
    TEXT_LINE_END,
    TEXT_START,
    TEXT_END,
    TEXT_UNDO,
    TEXT_REDO,
    TEXT_SELECT_ALL,
    TEXT_WORD_LEFT,
    TEXT_WORD_RIGHT,
    SCROLL_START,
    SCROLL_END,
    SCROLL_DOWN,
    SCROLL_UP,
    MAX
}

public enum ButtonId {
    LEFT,
    MIDDLE,
    RIGHT,
    DOUBLE,
    MAX
}

}
