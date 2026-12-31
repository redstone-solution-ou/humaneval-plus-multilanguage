def render(case, args, expected) -> str:
    nums = "[" + " ".join(L.int(int(x)) for x in args[0]) + "]"
    return "(check " + str(case) + " " + nums + " " + L.int(int(expected)) + ")"
