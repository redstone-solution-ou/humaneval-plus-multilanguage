def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    result = "{" + L.str(text) + ", " + L.bool(flag) + "}"
    return "check(" + ", ".join([L.int(case), L.str(s), L.str(c), result]) + ")"
