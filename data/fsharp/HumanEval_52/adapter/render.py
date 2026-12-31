def render(case, args, expected) -> str:
    numbers, threshold = args
    items = L.list([L.float(float(x)) for x in numbers])
    return f"check {case} ({items}) ({L.float(float(threshold))}) {L.bool(expected)}"
