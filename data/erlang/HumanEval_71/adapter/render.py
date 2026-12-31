def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            return L.float(value)
        return L.int(int(value))

    values = [L.int(case)] + [number(arg) for arg in args] + [number(expected)]
    return "check(" + ", ".join(values) + ")"
