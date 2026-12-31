def render(case, args, expected):
    items = ", ".join(L.int(x) for x in expected)
    return "check(" + L.int(case) + ", " + L.int(args[0]) + ", {" + items + "})"
