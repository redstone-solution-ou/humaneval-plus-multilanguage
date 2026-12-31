def render(case, args, expected) -> str:
    return f"Check({case}, {L.bigint(args[0])}, {L.str(expected)})"
