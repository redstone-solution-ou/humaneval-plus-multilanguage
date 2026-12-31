def render(case, args, expected):
    def opt(value):
        if value is None:
            return L.nothing()
        return L.just(L.int(value))

    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    pair = "(" + opt(expected[0]) + ", " + opt(expected[1]) + ")"
    return "check " + str(case) + " " + xs + " " + pair
