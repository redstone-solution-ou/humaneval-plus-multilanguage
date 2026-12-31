def render(case, args, expected):
    (l,) = args
    items = [L.int(int(x)) for x in l]
    return f"check({case}, {L.vector('Int64', items)}, {L.bool(expected)})"
