def render(case, args, expected) -> str:
    txt = args[0]
    return "check(" + ", ".join([L.int(case), L.str(txt), L.bool(expected)]) + ")"
