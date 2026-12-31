def render(case, args, expected) -> str:
    return f"check(t, {case}, {L.str(args[0])}, {L.int(expected)})"
