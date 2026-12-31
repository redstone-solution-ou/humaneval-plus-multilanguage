def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(s) for s in items) + "]"

    strings, substring = args
    return "test_check(" + ", ".join([
        L.int(case),
        str_list(strings),
        L.str(substring),
        str_list(expected),
    ]) + ")"
