def render(case, args, expected) -> str:
    def strings(values):
        return "[" + ", ".join(L.str(v) for v in values) + "]"

    first, second = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        strings(first),
        strings(second),
        strings(expected),
    )
