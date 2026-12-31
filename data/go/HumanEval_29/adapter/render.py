def render(case, args, expected) -> str:
    def str_slice(items):
        return "[]string{" + ", ".join(L.str(item) for item in items) + "}"

    strs, prefix = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), str_slice(strs), L.str(prefix), str_slice(expected)
    )
