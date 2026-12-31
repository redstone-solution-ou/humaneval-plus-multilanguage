def render(case, args, expected) -> str:
    paren_string = L.str(args[0])
    if len(expected) == 0:
        want = "integer(0)"
    else:
        want = "c(" + ", ".join(L.int(v) for v in expected) + ")"
    return f"check({L.int(case)}, {paren_string}, {want})"
