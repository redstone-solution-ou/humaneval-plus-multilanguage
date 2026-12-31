def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.float(args[0])}, {L.float(expected)})"
