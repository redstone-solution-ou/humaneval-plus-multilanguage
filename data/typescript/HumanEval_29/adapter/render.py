def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    strings, prefix = args
    return "check(" + ", ".join([
        L.int(case),
        str_list(strings),
        L.str(prefix),
        str_list(expected),
    ]) + ")"
