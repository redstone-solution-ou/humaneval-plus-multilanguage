def render(case, args, expected):
    numbers = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return f"check({L.int(case)}, {numbers}, {L.bool(expected)})"
