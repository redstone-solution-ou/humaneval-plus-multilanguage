def render(case, args, expected):
    xs = args[0]
    if any(isinstance(x, float) for x in xs):
        vector = L.vector("Float64", [L.float(x) for x in xs])
    else:
        vector = L.vector("Int64", [L.int(x) for x in xs])
    return f"check({case}, {vector}, {L.bool(expected)})"
