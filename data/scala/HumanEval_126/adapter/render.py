def render(case, args, expected):
    lst = "List[Long](" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + lst + ", " + L.bool(expected) + ")"
