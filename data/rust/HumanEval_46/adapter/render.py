def render(case, args, expected) -> str:
    return f"check({case}, {L.int(args[0])}, {L.i128(expected)})"
