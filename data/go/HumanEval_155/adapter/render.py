def render(case, args, expected) -> str:
    num = L.str(str(int(args[0])))
    even, odd = expected
    return "check(t, " + ", ".join([L.int(case), num, L.int(even), L.int(odd)]) + ")"
