def render(case, args, expected) -> str:
    numbers = "new long[] {" + ", ".join(L.long(x) for x in args[0]) + "}"
    return f"check({case}, {numbers}, {L.bool(expected)})"
