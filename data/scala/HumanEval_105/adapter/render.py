def render(case, args, expected):
    arr = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    exp = "List(" + ", ".join(L.str(s) for s in expected) + ")"
    return "check(" + L.int(case) + ", " + arr + ", " + exp + ")"
