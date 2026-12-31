def render(case, args, expected) -> str:
    n = args[0]
    return f"check({L.int(case)}, {L.int(n)}, {L.bool(expected)})"
