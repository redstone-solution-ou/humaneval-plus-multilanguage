def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(float(x)) for x in numbers)
    return f"check({case}, List({items}), {L.double(float(threshold))}, {L.bool(expected)})"
