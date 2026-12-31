def render(case, args, expected):
    items = ", ".join(L.str(str(int(v))) for v in expected)
    return "test_check(" + L.int(case) + ", " + L.int(args[0]) + ", [" + items + "])"
