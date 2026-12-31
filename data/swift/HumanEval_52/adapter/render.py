def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(v) for v in numbers)
    return f"check({L.int(case)}, [{items}], {L.double(threshold)}, {L.bool(expected)})"
