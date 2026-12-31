def render(case, args, expected):
    numbers = "[" + ", ".join(L.int(int(x)) for x in args[0]) + "]"
    result = "(" + ", ".join(L.int(int(x)) for x in expected) + ")"
    return f"check {case} {numbers} {result}"
