def render(case, args, expected):
    class_name, extensions = args
    items = ", ".join(L.str(item) for item in extensions)
    return f"check({L.int(case)}, {L.str(class_name)}, [{items}], {L.str(expected)})"
