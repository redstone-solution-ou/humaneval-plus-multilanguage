def render(case, args, expected) -> str:
    nums = L.row([L.num(int(v)) for v in args[0]])
    return f"check({L.num(case)}, {nums}, {L.num(int(expected))})"
