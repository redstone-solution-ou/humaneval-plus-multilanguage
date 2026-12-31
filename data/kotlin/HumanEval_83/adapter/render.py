def render(case, args, expected) -> str:
    return f"check({L.int(case)}, {L.long(args[0])}, {L.bigint(expected)})"
