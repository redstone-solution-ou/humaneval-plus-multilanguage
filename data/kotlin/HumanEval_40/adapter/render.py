def render(case, args, expected) -> str:
    numbers = "listOf<Long>(" + ", ".join(L.long(int(v)) for v in args[0]) + ")"
    return f"check({case}, {numbers}, {L.bool(expected)})"
