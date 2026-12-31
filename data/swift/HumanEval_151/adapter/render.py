def render(case, args, expected):
    def number(value):
        if isinstance(value, float):
            return ".double(" + L.double(value) + ")"
        return ".int(" + L.int(int(value)) + ")"

    numbers = "[" + ", ".join(number(v) for v in args[0]) + "]"
    return "check(" + L.int(case) + ", " + numbers + ", " + L.int(int(expected)) + ")"
