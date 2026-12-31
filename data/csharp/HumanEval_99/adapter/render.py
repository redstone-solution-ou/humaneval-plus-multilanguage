def render(case, args, expected) -> str:
    return f"Check({case}, {L.str(args[0])}, {L.bigint(expected)})"
