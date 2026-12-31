def render(case, args, expected) -> str:
    lst = args[0]
    if lst:
        vector = "c(" + ", ".join(L.num(x) for x in lst) + ")"
    else:
        vector = "numeric(0)"
    return f"check({L.int(case)}, {vector}, {L.num(expected)})"
