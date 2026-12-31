def render(case, args, expected):
    items = ", ".join(L.int(x) for x in expected)
    return "check(t, %s, %s, []int{%s})" % (L.int(case), L.str(args[0]), items)
