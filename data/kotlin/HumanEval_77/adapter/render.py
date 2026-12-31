def render(case, args, expected):
    a = args[0]
    return "check(" + L.int(case) + ", " + L.bigint(a) + ", " + L.bool(expected) + ")"
