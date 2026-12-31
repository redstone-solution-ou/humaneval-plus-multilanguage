def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "String " + L.str(v)
        if isinstance(v, float):
            return "Float (" + L.float(v) + ")"
        return "Int (" + L.int(v) + ")"

    items = ["(" + L.str(k) + ", " + value(v) + ")" for k, v in args[0].items()]
    return "check " + str(case) + " (" + L.list(items) + ") " + L.bool(expected)
