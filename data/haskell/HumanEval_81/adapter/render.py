def render(case, args, expected):
    grades = "[" + ", ".join(L.double(x) for x in args[0]) + "]"
    want = "[" + ", ".join(L.str(s) for s in expected) + "]"
    return f"check {case} {grades} {want}"
