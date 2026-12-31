def render(case, args, expected):
    def doubles(values):
        return "[" + ", ".join(L.double(float(v)) for v in values) + "]"

    return f"check {L.int(case)} {doubles(args[0])} {doubles(expected)}"
