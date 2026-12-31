def render(case, args, expected) -> str:
    (string,) = args
    return f"check({L.num(case)}, {L.str(string)}, {L.str(expected)})"
