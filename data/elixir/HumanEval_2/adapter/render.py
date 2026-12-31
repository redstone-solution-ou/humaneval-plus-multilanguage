def render(case, args, expected) -> str:
    number, = args
    return f"check({L.int(case)}, {L.float(number)}, {L.float(expected)})"
