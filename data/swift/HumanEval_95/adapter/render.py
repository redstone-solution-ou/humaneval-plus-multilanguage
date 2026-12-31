def render(case, args, expected):
    def scalar(v):
        if isinstance(v, bool):
            return L.bool(v)
        if isinstance(v, int):
            return L.int(v)
        if isinstance(v, float):
            return L.double(v)
        if isinstance(v, str):
            return L.str(v)
        raise TypeError("unsupported value: %r" % (v,))

    def key(v):
        if v is None:
            return "AnyHashable(" + L.nil() + " as Int?)"
        if isinstance(v, tuple):
            return "([" + ", ".join(key(x) for x in v) + "] as [AnyHashable])"
        return scalar(v)

    def dictionary(d):
        if not d:
            return "[:]"
        return "[" + ", ".join(key(k) + ": " + value(v) for k, v in d.items()) + "]"

    def value(v):
        if v is None:
            return "((" + L.nil() + " as Any?) as Any)"
        if isinstance(v, (list, tuple)):
            return "([" + ", ".join(value(x) for x in v) + "] as [Any])"
        if isinstance(v, dict):
            return "(" + dictionary(v) + " as [AnyHashable: Any])"
        return scalar(v)

    return "check(" + L.int(case) + ", " + dictionary(args[0]) + ", " + L.bool(expected) + ")"
