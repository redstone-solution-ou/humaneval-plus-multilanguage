def render(case, args, expected) -> str:
    a = L.str(str(int(args[0])))
    return "check(t, " + L.int(case) + ", " + a + ", " + L.bool(expected) + ")"
