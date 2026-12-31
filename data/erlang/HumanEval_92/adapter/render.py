def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    items = [str(case)] + [number(a) for a in args] + [L.bool(expected)]
    return "check(" + ", ".join(items) + ")"
