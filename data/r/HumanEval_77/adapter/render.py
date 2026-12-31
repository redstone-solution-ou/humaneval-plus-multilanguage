def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.num(args[0])}, {L.bool(expected)})"
