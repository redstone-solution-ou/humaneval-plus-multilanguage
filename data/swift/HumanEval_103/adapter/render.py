def render(case, args, expected) -> str:
    n, m = args
    if isinstance(expected, str):
        want = ".binary(" + L.str(expected) + ")"
    else:
        want = ".integer(" + L.int(expected) + ")"
    return "check(" + ", ".join([L.int(case), L.int(n), L.int(m), want]) + ")"
