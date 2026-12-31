def render(case, args, expected) -> str:
    (date,) = args
    return f"Check({case}, {L.str(date)}, {L.bool(expected)})"
