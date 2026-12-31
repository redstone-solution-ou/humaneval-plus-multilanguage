def render(case, args, expected):
    numbers = "listOf<Long>(" + ", ".join(L.long(x) for x in args[0]) + ")"
    result = L.null() if expected is None else L.long(expected)
    return f"check({case}, {numbers}, {result})"
