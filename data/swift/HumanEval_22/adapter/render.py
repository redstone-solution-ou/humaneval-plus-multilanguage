def render(case, args, expected) -> str:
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

    def key(k):
        if k is None:
            return "AnyHashable(Optional<Int>.none)"
        if isinstance(k, (list, tuple)):
            return "([" + ", ".join(key(x) for x in k) + "] as [AnyHashable])"
        return scalar(k)

    def value(v):
        if v is None:
            return "((" + L.nil() + " as Any?) as Any)"
        if isinstance(v, (list, tuple)):
            return "([" + ", ".join(value(x) for x in v) + "] as [Any])"
        if isinstance(v, dict):
            if not v:
                return "([:] as [AnyHashable: Any])"
            items = ", ".join(key(k) + ": " + value(x) for k, x in v.items())
            return "([" + items + "] as [AnyHashable: Any])"
        return scalar(v)

    values = "[" + ", ".join(value(v) for v in args[0]) + "]"
    result = "[" + ", ".join(L.int(v) for v in expected) + "]"
    return "check(" + str(case) + ", " + values + ", " + result + ")"
