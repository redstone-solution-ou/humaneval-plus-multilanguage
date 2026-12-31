def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    a, b, c = args
    parts = [L.int(case), number(a), number(b), number(c), L.bool(expected)]
    return "check(" + ", ".join(parts) + ")"
