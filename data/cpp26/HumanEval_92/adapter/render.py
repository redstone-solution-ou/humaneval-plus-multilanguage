def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return L.double(value)
        return L.int(int(value))

    items = [str(case)] + [number(a) for a in args] + [L.bool(expected)]
    return "test_check(" + ", ".join(items) + ")"
