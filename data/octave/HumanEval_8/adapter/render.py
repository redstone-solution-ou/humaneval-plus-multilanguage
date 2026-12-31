def render(case, args, expected) -> str:
    numbers = L.row([L.num(v) for v in args[0]])
    result = L.row([L.num(v) for v in expected])
    return f"check({case}, {numbers}, {result})"
