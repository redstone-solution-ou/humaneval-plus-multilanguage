def render(case, args, expected) -> str:
    x, n = args
    return "(check {} {} {} {})".format(
        L.int(case), L.int(x), L.int(n), L.bool(expected)
    )
