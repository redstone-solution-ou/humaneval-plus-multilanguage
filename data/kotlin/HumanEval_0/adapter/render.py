def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(x) for x in numbers)
    return f"check({L.int(case)}, listOf({items}), {L.double(threshold)}, {L.bool(expected)})"
