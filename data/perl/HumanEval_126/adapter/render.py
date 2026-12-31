def render(case, args, expected):
    lst = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({case}, {lst}, {L.bool(expected)})"
