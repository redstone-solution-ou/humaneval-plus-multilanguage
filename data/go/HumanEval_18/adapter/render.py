def render(case, args, expected) -> str:
    s, substr = args
    return "check(t, {}, {}, {}, {})".format(
        L.int(case), L.str(s), L.str(substr), L.int(expected)
    )
