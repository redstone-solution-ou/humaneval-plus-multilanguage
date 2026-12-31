def render(case, args, expected) -> str:
    num, = args
    return f"check({L.int(case)}, {L.str(num)}, {L.int(expected)})"
