def render(case, args, expected):
    lst = args[0]
    if lst:
        vec = "c(" + ", ".join(L.str(s) for s in lst) + ")"
    else:
        vec = "character(0)"
    return "check(" + L.int(case) + ", " + vec + ", " + L.str(expected) + ")"
