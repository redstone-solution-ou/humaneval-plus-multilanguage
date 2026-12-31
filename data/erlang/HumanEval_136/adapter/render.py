def render(case, args, expected) -> str:
    def opt(value):
        return L.atom("undefined") if value is None else L.int(value)

    items = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    result = "{" + ", ".join(opt(x) for x in expected) + "}"
    return f"check({L.int(case)}, {items}, {result})"
