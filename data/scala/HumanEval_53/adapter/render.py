def render(case, args, expected) -> str:
    x, y = args
    return f"check({L.int(case)}, {L.bigint(x)}, {L.bigint(y)}, {L.bigint(expected)})"
