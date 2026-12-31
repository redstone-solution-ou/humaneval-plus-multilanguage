def render(case, args, expected):
    xs = "listOf(" + ", ".join(L.long(v) for v in args[0]) + ")"
    return "check(" + L.int(case) + ", " + xs + ", " + L.double(expected) + ")"
