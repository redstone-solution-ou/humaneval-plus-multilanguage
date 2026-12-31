def render(case, args, expected) -> str:
    n, x, y = args
    values = [L.int(case), L.num(n), L.num(x), L.num(y), L.num(expected)]
    return "check(" + ", ".join(values) + ")"
