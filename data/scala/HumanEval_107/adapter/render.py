def render(case, args, expected):
    n = args[0]
    exp = "(" + ", ".join(L.long(x) for x in expected) + ")"
    return "check(" + L.int(case) + ", " + L.long(n) + ", " + exp + ")"
