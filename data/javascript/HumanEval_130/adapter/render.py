def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    items = ", ".join(number(v) for v in expected)
    return f"check({L.int(case)}, {L.int(args[0])}, [{items}])"
