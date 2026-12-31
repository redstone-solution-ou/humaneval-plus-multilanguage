def render(case, args, expected) -> str:
    strings = args[0]
    if strings:
        vec = "c(" + ", ".join(L.str(s) for s in strings) + ")"
    else:
        vec = "character(0)"
    exp = L.null() if expected is None else L.str(expected)
    return f"check({L.int(case)}, {vec}, {exp})"
