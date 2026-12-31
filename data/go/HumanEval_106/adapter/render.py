def render(case, args, expected):
    items = ", ".join(L.str(str(int(v))) for v in expected)
    return "check(t, %s, %s, []string{%s})" % (L.int(case), L.int(args[0]), items)
