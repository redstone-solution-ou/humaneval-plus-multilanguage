def render(case, args, expected) -> str:
    q, w = args
    items = ", ".join(L.float(x) if isinstance(x, float) else L.int(x) for x in q)
    return f"test_check({L.int(case)}, [{items}], {L.int(w)}, {L.bool(expected)})"
