def render(case, args, expected) -> str:
    class_name, extensions = args
    if extensions:
        items = "c(" + ", ".join(L.str(e) for e in extensions) + ")"
    else:
        items = "character(0)"
    return f"check({L.int(case)}, {L.str(class_name)}, {items}, {L.str(expected)})"
