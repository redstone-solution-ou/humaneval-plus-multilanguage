def render(case, args, expected) -> str:
    lst, x = args
    rows = L.cell([L.row([L.num(v) for v in row]) for row in lst])
    if len(expected) == 0:
        want = "zeros(0, 2)"
    else:
        want = "[" + "; ".join(
            ", ".join(L.num(v) for v in pair) for pair in expected
        ) + "]"
    return f"check({case}, {rows}, {L.num(x)}, {want})"
