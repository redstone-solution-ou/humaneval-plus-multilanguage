def render(case, args, expected) -> str:
    lst, x = args
    rows = "[" + ", ".join(
        "[" + ", ".join(L.int(v) for v in row) + "]" for row in lst
    ) + "]"
    pairs = "[" + ", ".join(
        "(" + ", ".join(L.int(v) for v in pair) + ")" for pair in expected
    ) + "]"
    return f"check {L.int(case)} {rows} ({L.int(x)}) {pairs}"
