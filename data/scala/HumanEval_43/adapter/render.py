def render(case, args, expected) -> str:
    numbers = ", ".join(L.long(int(x)) for x in args[0])
    return f"check({L.int(case)}, List({numbers}), {L.bool(expected)})"
