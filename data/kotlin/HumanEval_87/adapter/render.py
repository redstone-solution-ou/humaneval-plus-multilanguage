def render(case, args, expected) -> str:
    lst, x = args
    rows = ", ".join(
        "listOf(" + ", ".join(L.long(v) for v in row) + ")" for row in lst
    )
    pairs = ", ".join(
        "Pair(" + L.long(r) + ", " + L.long(c) + ")" for r, c in expected
    )
    return (
        "check(" + str(case) + ", listOf(" + rows + "), "
        + L.long(x) + ", listOf(" + pairs + "))"
    )
