def render(case, args, expected):
    def strs(items):
        return "[" + " ".join(L.str(s) for s in items) + "]"

    strings, substring = args
    return "(check {} {} {} {})".format(
        case, strs(strings), L.str(substring), strs(expected)
    )
