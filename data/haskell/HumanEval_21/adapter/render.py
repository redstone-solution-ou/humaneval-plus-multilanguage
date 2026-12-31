def render(case, args, expected):
    def doubles(values):
        return "[" + ", ".join(L.double(v) for v in values) + "]"

    return "check " + L.int(case) + " " + doubles(args[0]) + " " + doubles(expected)
