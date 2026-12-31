def render(case, args, expected):
    arr = args[0]
    if arr:
        vec = "c(" + ", ".join(L.float(float(x)) for x in arr) + ")"
    else:
        vec = "numeric(0)"
    return "check(" + L.int(case) + ", " + vec + ", " + L.int(expected) + ")"
