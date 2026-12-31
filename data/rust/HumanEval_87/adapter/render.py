def render(case, args, expected) -> str:
    lst, x = args
    rows = ", ".join(
        "vec![" + ", ".join(L.int(v) for v in row) + "]" for row in lst
    )
    coords = ", ".join(
        "(" + L.int(r) + ", " + L.int(c) + ")" for r, c in expected
    )
    return f"check({case}, &[{rows}], {L.int(x)}, &[{coords}])"
