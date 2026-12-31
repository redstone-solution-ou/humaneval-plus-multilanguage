def render(case, args, expected):
    xs, t = args
    items = ", ".join(L.double(float(x)) for x in xs)
    return f"check {case} [{items}] ({L.double(float(t))}) {L.bool(expected)}"
