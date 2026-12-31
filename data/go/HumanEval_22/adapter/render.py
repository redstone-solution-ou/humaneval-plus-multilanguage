def render(case, args, expected):
    def key(value):
        # A slice is not a valid map key in Go, but an array is.
        if isinstance(value, tuple):
            return "[%d]any{%s}" % (len(value), ", ".join(key(v) for v in value))
        return dynamic(value)

    def dynamic(value):
        if value is None:
            return L.nil()
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return "int(" + L.int(value) + ")"
        if isinstance(value, float):
            return "float64(" + L.float(value) + ")"
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, (list, tuple)):
            return "[]any{" + ", ".join(dynamic(v) for v in value) + "}"
        if isinstance(value, dict):
            if all(isinstance(k, str) for k in value):
                items = ", ".join(L.str(k) + ": " + dynamic(v) for k, v in value.items())
                return "map[string]any{" + items + "}"
            items = ", ".join(key(k) + ": " + dynamic(v) for k, v in value.items())
            return "map[any]any{" + items + "}"
        raise TypeError("unsupported value: %r" % (value,))

    values = "[]any{" + ", ".join(dynamic(v) for v in args[0]) + "}"
    result = "[]int{" + ", ".join(L.int(v) for v in expected) + "}"
    return "check(t, " + L.int(case) + ", " + values + ", " + result + ")"
