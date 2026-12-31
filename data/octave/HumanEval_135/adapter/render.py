def render(case, args, expected) -> str:
    (arr,) = args
    items = [L.float(x) if isinstance(x, float) else L.num(x) for x in arr]
    return f"check({case}, {L.row(items)}, {L.num(expected)})"
