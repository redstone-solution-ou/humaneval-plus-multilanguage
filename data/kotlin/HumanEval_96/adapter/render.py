def render(case, args, expected):
    n = args[0]
    if expected:
        items = "listOf(" + ", ".join(L.long(x) for x in expected) + ")"
    else:
        items = "emptyList<Long>()"
    return "check(" + str(case) + ", " + L.long(n) + ", " + items + ")"
