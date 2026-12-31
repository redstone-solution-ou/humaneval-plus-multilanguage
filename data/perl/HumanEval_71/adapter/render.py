def render(case, args, expected) -> str:
    def num(value):
        if isinstance(value, bool):
            return L.bool(value)
        if isinstance(value, int):
            return L.int(value)
        return L.float(value)

    parts = [L.int(case)] + [num(v) for v in args] + [num(expected)]
    return "check(" + ", ".join(parts) + ")"
