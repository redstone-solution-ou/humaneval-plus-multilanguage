def render(case, args, expected) -> str:
    arr = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return f"check({L.int(case)}, {arr}, {L.long(expected)})"
