def render(case, args, expected):
    def big(value):
        return L.str(str(int(value)))

    items = ", ".join(big(v) for v in expected)
    return "check(t, %s, %s, []string{%s})" % (L.int(case), big(args[0]), items)
