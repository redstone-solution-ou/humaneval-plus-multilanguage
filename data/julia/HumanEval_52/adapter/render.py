def render(case, args, expected) -> str:
    numbers, threshold = args
    if all(isinstance(x, int) for x in numbers):
        vector = L.vector("Int64", [L.int(int(x)) for x in numbers])
    else:
        vector = L.vector("Float64", [L.float(float(x)) for x in numbers])
    if isinstance(threshold, int):
        limit = L.int(int(threshold))
    else:
        limit = L.float(threshold)
    return f"check({case}, {vector}, {limit}, {L.bool(expected)})"
