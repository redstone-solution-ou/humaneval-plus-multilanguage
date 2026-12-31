def render(case, args, expected) -> str:
    number, = args
    return f"check({L.int(case)}, {L.int(number)}, {L.str(expected)})"
