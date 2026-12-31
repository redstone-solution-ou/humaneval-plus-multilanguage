def render(case, args, expected) -> str:
    s, n = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), L.str(s), L.int(n), L.int(expected)
    )
