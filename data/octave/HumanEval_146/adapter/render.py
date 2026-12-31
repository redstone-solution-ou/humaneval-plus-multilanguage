def render(case, args, expected) -> str:
    nums = L.row([L.num(x) for x in args[0]])
    return f"check({L.num(case)}, {nums}, {L.num(expected)})"
