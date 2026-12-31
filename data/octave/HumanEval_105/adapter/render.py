def render(case, args, expected) -> str:
    arr = L.row([L.num(x) for x in args[0]])
    names = L.cell([L.str(s) for s in expected])
    return f"check({L.num(case)}, {arr}, {names})"
