def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.str(args[0])}, {L.bigint(expected)})"
