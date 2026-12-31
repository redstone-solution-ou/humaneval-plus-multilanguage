def render(case, args, expected):
    lst = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    if expected is None:
        exp = "None"
    else:
        exp = "Some(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + lst + ", " + exp + ")"
