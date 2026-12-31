def render(case, args, expected) -> str:
    arr = args[0]
    if len(arr) == 0:
        vec = "numeric(0)"
    else:
        vec = "c(" + ", ".join(L.num(x) for x in arr) + ")"
    return "check(" + L.int(case) + ", " + vec + ", " + L.int(expected) + ")"
