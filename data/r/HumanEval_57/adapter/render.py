def render(case, args, expected) -> str:
    def number(x):
        if isinstance(x, float):
            return L.float(x)
        return L.num(int(x))

    items = args[0]
    if len(items) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(number(x) for x in items) + ")"
    return f"check({L.int(case)}, {vector}, {L.bool(expected)})"
