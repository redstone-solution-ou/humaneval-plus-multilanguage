def render(case, args, expected):
    arr = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    exp = L.none() if expected is None else "Some(" + L.long(expected) + ")"
    return "check(" + L.int(case) + ", " + arr + ", " + exp + ")"
