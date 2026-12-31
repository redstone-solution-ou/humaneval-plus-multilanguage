def render(case, args, expected) -> str:
    numbers = "[" + ", ".join(L.int(n) for n in args[0]) + "]"
    return f"check({L.int(case)}, {numbers}, {L.int(expected)})"
