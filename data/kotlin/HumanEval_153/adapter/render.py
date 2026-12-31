def render(case, args, expected) -> str:
    class_name, extensions = args
    if extensions:
        items = "listOf(" + ", ".join(L.str(e) for e in extensions) + ")"
    else:
        items = "emptyList<String>()"
    return f"check({L.int(case)}, {L.str(class_name)}, {items}, {L.str(expected)})"
