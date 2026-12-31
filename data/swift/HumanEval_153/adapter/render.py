def render(case, args, expected) -> str:
    class_name, extensions = args
    items = ", ".join(L.str(x) for x in extensions)
    return f"check({L.int(case)}, {L.str(class_name)}, [{items}], {L.str(expected)})"
