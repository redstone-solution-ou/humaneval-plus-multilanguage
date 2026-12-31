def render(case, args, expected) -> str:
    def strs(items):
        if not items:
            return "character(0)"
        return "c(" + ", ".join(L.str(s) for s in items) + ")"

    strings, substring = args
    return "check(" + ", ".join([
        L.int(case),
        strs(strings),
        L.str(substring),
        strs(expected),
    ]) + ")"
