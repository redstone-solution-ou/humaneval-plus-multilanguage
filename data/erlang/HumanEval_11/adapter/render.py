def render(case, args, expected) -> str:
    a, b = args
    return "check(" + ", ".join([L.int(case), L.str(a), L.str(b), L.str(expected)]) + ")"
