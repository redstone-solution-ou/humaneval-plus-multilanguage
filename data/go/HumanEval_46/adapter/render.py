def render(case, args, expected) -> str:
    return f"check(t, {L.int(case)}, {L.int(args[0])}, {L.str(str(expected))})"
