def render(case, args, expected) -> str:
    numbers = L.list([L.float(float(x)) for x in args[0]])
    result = "(" + ", ".join(L.float(float(x)) for x in expected) + ")"
    return f"check {case} {numbers} {result}"
