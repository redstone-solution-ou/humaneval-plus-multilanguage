def render(case, args, expected) -> str:
    nums = "[" + " ".join(L.int(x) for x in args[0]) + "]"
    return "(check " + L.int(case) + " " + nums + " " + L.int(expected) + ")"
