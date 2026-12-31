def render(case, args, expected):
    def big(value):
        return "mustBig(" + L.str(str(int(value))) + ")"

    x, y = args
    return "check(t, " + ", ".join([L.int(case), big(x), big(y), big(expected)]) + ")"
