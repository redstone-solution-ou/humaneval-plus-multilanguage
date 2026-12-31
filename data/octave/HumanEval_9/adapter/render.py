def render(case, args, expected) -> str:
    numbers = L.row([L.num(x) for x in args[0]])
    result = L.row([L.num(x) for x in expected])
    return f"check({L.num(case)}, {numbers}, {result})"
