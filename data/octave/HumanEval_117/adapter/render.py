def render(case, args, expected) -> str:
    s, n = args
    return "check({}, {}, {}, {})".format(
        L.num(case),
        L.str(s),
        L.num(n),
        L.cell([L.str(word) for word in expected]),
    )
