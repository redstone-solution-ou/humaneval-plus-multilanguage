def render(case, args, expected) -> str:
    string = args[0]
    return f"check({L.int(case)}, {L.str(string)}, {L.int(expected)})"
