def render(case, args, expected) -> str:
    n = args[0]
    return f"Check({case}, {L.bigint(n)}, {L.bigint(expected)})"
