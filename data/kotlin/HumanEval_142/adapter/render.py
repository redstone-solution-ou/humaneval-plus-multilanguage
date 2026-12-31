def render(case, args, expected):
    numbers = "listOf(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + numbers + ", " + L.bigint(expected) + ")"
