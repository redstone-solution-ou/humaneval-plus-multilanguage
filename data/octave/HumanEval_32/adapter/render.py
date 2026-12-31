def render(case, args, expected) -> str:
    xs = L.row([L.num(v) for v in args[0]])
    return f"check({L.num(case)}, {xs}, {L.float(expected)})"
