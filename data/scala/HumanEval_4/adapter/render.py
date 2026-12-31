def render(case, args, expected) -> str:
    numbers = "List(" + ", ".join(L.double(x) for x in args[0]) + ")"
    return f"check({L.int(case)}, {numbers}, {L.double(expected)})"
