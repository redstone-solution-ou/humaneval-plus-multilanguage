def render(case, args, expected):
    numbers = args[0]
    if numbers:
        items = "new List<long> { " + ", ".join(L.long(x) for x in numbers) + " }"
    else:
        items = "new List<long>()"
    result = L.null() if expected is None else L.long(expected)
    return f"Check({case}, {items}, {result})"
