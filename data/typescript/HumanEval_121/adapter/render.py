def render(case, args, expected) -> str:
    lst = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "check(" + L.int(case) + ", " + lst + ", " + L.int(expected) + ")"
