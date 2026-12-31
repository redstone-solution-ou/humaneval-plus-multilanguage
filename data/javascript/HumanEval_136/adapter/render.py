def render(case, args, expected) -> str:
    def opt(value):
        return L.null() if value is None else L.int(value)

    numbers = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    pair = "[" + ", ".join(opt(x) for x in expected) + "]"
    return f"check({L.int(case)}, {numbers}, {pair})"
