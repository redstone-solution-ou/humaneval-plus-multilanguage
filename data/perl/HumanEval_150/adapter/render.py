def render(case, args, expected) -> str:
    n, x, y = args
    values = [L.int(case), L.int(n), L.int(x), L.int(y), L.int(expected)]
    return "check(" + ", ".join(values) + ")"
