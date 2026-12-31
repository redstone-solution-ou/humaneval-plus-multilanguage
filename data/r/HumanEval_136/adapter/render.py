def render(case, args, expected) -> str:
    def optional(value):
        return L.null() if value is None else L.num(value)

    numbers = args[0]
    if numbers:
        vector = "c(" + ", ".join(L.num(n) for n in numbers) + ")"
    else:
        vector = "numeric(0)"
    pair = "list(" + ", ".join(optional(v) for v in expected) + ")"
    return f"check({L.int(case)}, {vector}, {pair})"
