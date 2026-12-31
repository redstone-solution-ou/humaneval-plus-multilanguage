def render(case, args, expected) -> str:
    def str_list(items):
        return "[]string{" + ", ".join(L.str(s) for s in items) + "}"

    strs, substring = args
    return "check(t, " + ", ".join([
        L.int(case),
        str_list(strs),
        L.str(substring),
        str_list(expected),
    ]) + ")"
