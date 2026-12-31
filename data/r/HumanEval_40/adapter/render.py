def render(case, args, expected) -> str:
    (l,) = args
    if len(l) == 0:
        vector = "numeric(0)"
    else:
        vector = "c(" + ", ".join(L.num(x) for x in l) + ")"
    return f"check({L.int(case)}, {vector}, {L.bool(expected)})"
