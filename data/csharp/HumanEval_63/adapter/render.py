def render(case, args, expected) -> str:
    return f"Check({case}, {L.long(args[0])}, {L.bigint(expected)})"
