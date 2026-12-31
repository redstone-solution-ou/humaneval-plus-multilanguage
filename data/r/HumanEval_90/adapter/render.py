def render(case, args, expected) -> str:
    lst = args[0]
    if len(lst) == 0:
        vec = "numeric(0)"
    else:
        vec = "c(" + ", ".join(L.num(x) for x in lst) + ")"
    exp = L.null() if expected is None else L.num(expected)
    return "check(" + L.int(case) + ", " + vec + ", " + exp + ")"
