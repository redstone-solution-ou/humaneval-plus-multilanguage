def render(case, args, expected) -> str:
    lst, x = args
    rows = ", ".join("{" + ", ".join(L.long(v) for v in row) + "}" for row in lst)
    coords = ", ".join(
        "new Solution.Coordinate(" + ", ".join(L.long(v) for v in item) + ")"
        for item in expected
    )
    return (
        "check(" + str(case) + ", new long[][] {" + rows + "}, "
        + L.long(x) + ", List.of(" + coords + "))"
    )
