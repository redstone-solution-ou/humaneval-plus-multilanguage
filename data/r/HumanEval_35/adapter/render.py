def render(case, args, expected):
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    items = args[0]
    if items:
        vector = "c(" + ", ".join(number(v) for v in items) + ")"
    else:
        vector = "numeric(0)"
    return f"check({L.int(case)}, {vector}, {number(expected)})"
