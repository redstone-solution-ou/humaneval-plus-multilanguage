def render(case, args, expected):
    lst = args[0]
    items = "listOf<Long>(" + ", ".join(L.long(x) for x in lst) + ")"
    return "check(" + str(case) + ", " + items + ", " + L.long(expected) + ")"
