def render(case, args, expected) -> str:
    lst = "List(" + ", ".join(L.long(x) for x in args[0]) + ")"
    return "check(" + L.int(case) + ", " + lst + ", " + L.bigint(expected) + ")"
