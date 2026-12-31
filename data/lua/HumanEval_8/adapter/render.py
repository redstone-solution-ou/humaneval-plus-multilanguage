def render(case, args, expected) -> str:
    numbers = "{" + ", ".join(L.int(n) for n in args[0]) + "}"
    return f"check({case}, {numbers}, {L.int(expected[0])}, {L.int(expected[1])})"
