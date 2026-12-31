def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(x) for x in numbers)
    return f"check({case}, listOf<Double>({items}), {L.double(threshold)}, {L.bool(expected)})"
