def render(case, args, expected) -> str:
    strings = args[0]
    if strings:
        vector = "c(" + ", ".join(L.str(s) for s in strings) + ")"
    else:
        vector = "character(0)"
    return f"check({L.int(case)}, {vector}, {L.str(expected)})"
