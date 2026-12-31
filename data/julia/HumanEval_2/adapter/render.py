def render(case, args, expected) -> str:
    number = args[0]
    return f"check({case}, {L.float(number)}, {L.float(expected)})"
