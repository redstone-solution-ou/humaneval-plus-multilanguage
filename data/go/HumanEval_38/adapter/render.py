def render(case, args, expected) -> str:
    return "check(t, " + ", ".join([L.int(case), L.str(args[0]), L.str(expected)]) + ")"
