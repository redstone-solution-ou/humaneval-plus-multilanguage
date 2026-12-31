def render(case, args, expected):
    numbers, threshold = args
    items = "[" + "; ".join(L.float(x) for x in numbers) + "]"
    return f"check {case} {items} ({L.float(threshold)}) {L.bool(expected)}"
