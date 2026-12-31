def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    strings, substring = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        str_list(strings),
        L.str(substring),
        str_list(expected),
    )
