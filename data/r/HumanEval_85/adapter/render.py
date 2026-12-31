def render(case, args, expected) -> str:
    lst = args[0]
    if lst:
        vec = "c(" + ", ".join(L.num(x) for x in lst) + ")"
    else:
        vec = "numeric(0)"
    return "check(" + L.int(case) + ", " + vec + ", " + L.num(expected) + ")"
