def render(case, args, expected):
    arr = "[" + "; ".join(L.int64(x) for x in args[0]) + "]"
    exp = "[" + "; ".join(L.str(s) for s in expected) + "]"
    return f"check {case} {arr} {exp}"
