def render(case, args, expected) -> str:
    arr = L.row([L.num(x) for x in args[0]])
    exp = L.row([L.num(x) for x in expected])
    return f"check({case}, {arr}, {exp})"
