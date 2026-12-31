def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    strings, prefix = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        str_list(strings),
        L.str(prefix),
        str_list(expected),
    )
