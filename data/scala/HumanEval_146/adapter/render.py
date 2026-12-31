def render(case, args, expected):
    nums = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + nums + ", " + L.long(expected) + ")"
