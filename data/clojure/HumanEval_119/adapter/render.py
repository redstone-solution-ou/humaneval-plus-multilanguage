def render(case, args, expected) -> str:
    strs = "[" + " ".join(L.str(s) for s in args[0]) + "]"
    return "(check " + L.int(case) + " " + strs + " " + L.str(expected) + ")"
