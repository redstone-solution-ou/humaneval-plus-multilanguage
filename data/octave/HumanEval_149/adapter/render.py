def render(case, args, expected) -> str:
    lst = L.cell([L.str(s) for s in args[0]])
    want = L.cell([L.str(s) for s in expected])
    return f"check({L.num(case)}, {lst}, {want})"
