def render(case, args, expected) -> str:
    lst, x = args
    rows = ", ".join(
        "List(" + ", ".join(L.long(v) for v in row) + ")" for row in lst
    )
    coords = ", ".join(
        "(" + L.long(p[0]) + ", " + L.long(p[1]) + ")" for p in expected
    )
    return (
        "check(" + str(case) + ", List(" + rows + "), " + L.long(x)
        + ", List(" + coords + "))"
    )
