def render(case, args, expected) -> str:
    def vec(items):
        if len(items) == 0:
            return "character(0)"
        return "c(" + ", ".join(L.str(s) for s in items) + ")"

    strings, prefix = args
    return "check(" + ", ".join(
        [L.int(case), vec(strings), L.str(prefix), vec(expected)]
    ) + ")"
