def render(case, args, expected):
    def str_list(items):
        if not items:
            return "new List<string>()"
        return "new List<string> { " + ", ".join(L.str(s) for s in items) + " }"

    strings, prefix = args
    return "Check(" + ", ".join([
        L.int(case),
        str_list(strings),
        L.str(prefix),
        str_list(expected),
    ]) + ")"
