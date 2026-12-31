def render(case, args, expected) -> str:
    number = args[0]
    return f"check({L.int(case)}, {L.int(number)}, {L.str(expected)})"
