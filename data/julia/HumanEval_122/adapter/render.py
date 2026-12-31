def render(case, args, expected):
    arr, k = args
    items = [L.int(x) for x in arr]
    return f"check({case}, {L.vector('Int64', items)}, {L.int(k)}, {L.int(expected)})"
