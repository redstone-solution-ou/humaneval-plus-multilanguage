def render(case, args, expected) -> str:
    message = args[0]
    return f"check({L.int(case)}, {L.str(message)}, {L.str(expected)})"
