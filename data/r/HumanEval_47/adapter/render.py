def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    items = args[0]
    if items:
        x = "c(" + ", ".join(number(v) for v in items) + ")"
    else:
        x = "numeric(0)"
    return f"check({L.int(case)}, {x}, {number(expected)})"
