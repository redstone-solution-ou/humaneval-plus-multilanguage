def render(case, args, expected) -> str:
    number, need, remaining = args
    values = ", ".join(L.int(v) for v in (number, need, remaining))
    pair = "(" + ", ".join(L.int(v) for v in expected) + ")"
    return f"check({L.int(case)}, {values}, {pair})"
