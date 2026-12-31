def render(case, args, expected) -> str:
    xs = "[" + " ".join(L.int(v) for v in args[0]) + "]"
    return "(check " + L.int(case) + " " + xs + " " + L.double(expected) + ")"
