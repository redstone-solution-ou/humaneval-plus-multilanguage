def render(case, args, expected) -> str:
    def number(value):
        return L.float(value) if isinstance(value, float) else L.int(value)

    items = ", ".join(number(v) for v in expected)
    return f"check({L.int(case)}, {L.int(args[0])}, [{items}])"
