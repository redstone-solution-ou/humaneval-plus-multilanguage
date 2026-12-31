def render(case, args, expected) -> str:
    x, n = args
    return f"check({L.int(case)}, {L.bigint(x)}, {L.bigint(n)}, {L.bool(expected)})"
