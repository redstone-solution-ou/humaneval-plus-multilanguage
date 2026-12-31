def render(case, args, expected) -> str:
    a, b = args
    if len(expected) == 0:
        want = "numeric(0)"
    else:
        want = "c(" + ", ".join(L.num(x) for x in expected) + ")"
    return f"check({L.int(case)}, {L.num(a)}, {L.num(b)}, {want})"
