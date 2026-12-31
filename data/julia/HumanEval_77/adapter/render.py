def render(case, args, expected) -> str:
    return f"check({case}, {L.bigint(args[0])}, {L.bool(expected)})"
