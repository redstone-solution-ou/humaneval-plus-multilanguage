def render(case, args, expected) -> str:
    xs = args[0]
    if len(xs) == 0:
        vec = "numeric(0)"
    else:
        vec = "c(" + ", ".join(L.num(v) for v in xs) + ")"
    return "check(" + L.int(case) + ", " + vec + ", " + L.float(expected) + ")"
