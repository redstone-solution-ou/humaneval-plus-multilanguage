def render(case, args, expected) -> str:
    n = args[0]
    return f"check(t, {case}, {L.int(n)}, {L.int(expected)})"
