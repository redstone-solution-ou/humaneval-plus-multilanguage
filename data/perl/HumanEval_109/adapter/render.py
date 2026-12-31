def render(case, args, expected):
    arr = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({case}, {arr}, {L.bool(expected)})"
