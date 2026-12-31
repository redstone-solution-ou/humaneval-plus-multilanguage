def render(case, args, expected):
    numbers = "[" + ", ".join(L.float(float(x)) for x in args[0]) + "]"
    pair = "{" + ", ".join(L.float(float(x)) for x in expected) + "}"
    return f"check({L.int(case)}, {numbers}, {pair})"
