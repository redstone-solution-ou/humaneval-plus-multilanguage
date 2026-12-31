def render(case, args, expected) -> str:
    x, y = args
    values = [case, x, y, expected]
    return "check(" + ", ".join(L.num(int(v)) for v in values) + ")"
