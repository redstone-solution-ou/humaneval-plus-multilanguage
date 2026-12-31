def render(case, args, expected):
    number, need, remaining = args
    values = " ".join(L.int(v) for v in (number, need, remaining))
    pair = "(" + ", ".join(L.int(v) for v in expected) + ")"
    return f"check {case} {values} {pair}"
