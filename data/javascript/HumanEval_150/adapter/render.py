def render(case, args, expected) -> str:
    n, x, y = args
    parts = [str(case), L.int(n), L.int(x), L.int(y), L.int(expected)]
    return "check(" + ", ".join(parts) + ")"
