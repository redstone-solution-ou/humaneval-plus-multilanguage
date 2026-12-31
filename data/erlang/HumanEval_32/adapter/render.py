def render(case, args, expected):
    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return f"check({L.int(case)}, {xs}, {L.float(expected)})"
