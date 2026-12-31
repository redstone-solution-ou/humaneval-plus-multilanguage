def render(case, args, expected) -> str:
    (string,) = args
    return f"check({L.int(case)}, {L.str(string)}, {L.int(expected)})"
