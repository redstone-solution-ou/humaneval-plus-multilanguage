def render(case, args, expected) -> str:
    x, n = args
    return f"Check({case}, {L.bigint(x)}, {L.bigint(n)}, {L.bool(expected)})"
