def render(case, args, expected) -> str:
    number, = args
    return f"check(t, {L.int(case)}, {L.int(number)}, {L.str(expected)})"
