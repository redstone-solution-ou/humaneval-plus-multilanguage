def render(case, args, expected) -> str:
    xs = "[" + ", ".join(L.double(v) for v in args[0]) + "]"
    return "check " + L.int(case) + " " + xs + " (" + L.double(expected) + ")"
