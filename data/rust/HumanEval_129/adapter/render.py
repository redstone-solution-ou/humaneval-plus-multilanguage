def render(case, args, expected) -> str:
    grid, k = args
    rows = ", ".join(
        "vec![" + ", ".join(L.int(v) for v in row) + "]" for row in grid
    )
    result = ", ".join(L.int(v) for v in expected)
    return f"check({case}, &[{rows}], {L.int(k)}, &[{result}])"
