def render(case, args, expected):
    def boxed(v):
        if v is None:
            return "(null: obj)"
        if isinstance(v, bool):
            return "box (" + L.bool(v) + ")"
        if isinstance(v, int):
            return "box (" + L.int64(v) + ")"
        if isinstance(v, float):
            return "box (" + L.float(v) + ")"
        if isinstance(v, str):
            return "box (" + L.str(v) + ")"
        if isinstance(v, list):
            if not v:
                return "box ([]: obj list)"
            return "box (" + L.list([boxed(x) for x in v]) + ")"
        if isinstance(v, tuple):
            if not v:
                return "box ()"
            if len(v) == 1:
                return "box (System.Tuple.Create<obj>(" + boxed(v[0]) + "))"
            return "box (" + ", ".join(boxed(x) for x in v) + ")"
        if isinstance(v, dict):
            if not v:
                return "box (dict ([]: (obj * obj) list))"
            pairs = ["(" + boxed(k) + ", " + boxed(x) + ")" for k, x in v.items()]
            return "box (dict " + L.list(pairs) + ")"
        raise TypeError("unsupported value type: " + type(v).__name__)

    values = L.list([boxed(v) for v in args[0]])
    result = L.list([L.int64(v) for v in expected])
    return "check " + str(case) + " " + values + " " + result
