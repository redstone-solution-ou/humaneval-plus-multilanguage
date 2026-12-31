def render(case, args, expected) -> str:
    number, = args
    return f"check({L.int(case)}, {L.long(number)}, {L.str(expected)})"
