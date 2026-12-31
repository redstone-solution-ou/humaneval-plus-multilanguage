def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.double(float(x)) for x in args[0]) + "]"
    return f"check({case}, {numbers}, {L.int(expected)})"
