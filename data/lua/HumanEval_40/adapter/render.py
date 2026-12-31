def render(case, args, expected) -> str:
    numbers = "{" + ", ".join(L.int(int(value)) for value in args[0]) + "}"
    return f"check({case}, {numbers}, {L.bool(expected)})"
