def render(case, args, expected) -> str:
    arr = "[" + ", ".join(L.bigint(x) for x in args[0]) + "]"
    return "check(" + L.int(case) + ", " + arr + ", " + L.int(expected) + ")"
