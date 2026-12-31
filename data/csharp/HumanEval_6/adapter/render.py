def render(case, args, expected):
    items = ", ".join(L.long(x) for x in expected)
    lst = "new List<long> { " + items + " }" if items else "new List<long>()"
    return "Test.Check(" + str(case) + ", " + L.str(args[0]) + ", " + lst + ")"
