def render(case, args, expected):
    def str_list(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    strings, substring = args
    return "check({}, {}, {}, {})".format(
        L.int(case), str_list(strings), L.str(substring), str_list(expected)
    )
