def render(case, args, expected) -> str:
    arr = args[0]
    if arr:
        vec = "c(" + ", ".join(L.num(x) for x in arr) + ")"
    else:
        vec = "numeric(0)"
    return f"check({L.int(case)}, {vec}, {L.bool(expected)})"
