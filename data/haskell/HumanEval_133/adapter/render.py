def render(case, args, expected):
    xs = "[" + ", ".join(L.double(x) for x in args[0]) + "]"
    return f"check {case} {xs} ({L.int(expected)})"
