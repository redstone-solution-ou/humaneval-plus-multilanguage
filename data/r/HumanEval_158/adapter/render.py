def render(case, args, expected) -> str:
    words = args[0]
    if words:
        rendered = "c(" + ", ".join(L.str(w) for w in words) + ")"
    else:
        rendered = "character(0)"
    return f"check({L.int(case)}, {rendered}, {L.str(expected)})"
