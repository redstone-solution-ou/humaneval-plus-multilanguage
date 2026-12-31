def render(case, args, expected) -> str:
    (date,) = args
    return f"check({L.int(case)}, {L.str(date)}, {L.bool(expected)})"
