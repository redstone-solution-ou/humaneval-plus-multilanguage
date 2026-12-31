def render(case, args, expected):
    operations = L.vector("Int64", [L.int(x) for x in args[0]])
    return f"check({case}, {operations}, {L.bool(expected)})"
