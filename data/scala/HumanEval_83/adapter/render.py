def render(case, args, expected) -> str:
    n = args[0]
    return f"check({L.int(case)}, {L.long(n)}, {L.bigint(expected)})"
