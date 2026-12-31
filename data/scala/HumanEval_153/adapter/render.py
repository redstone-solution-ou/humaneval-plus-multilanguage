def render(case, args, expected):
    class_name, extensions = args
    items = ", ".join(L.str(e) for e in extensions)
    return f"check({L.int(case)}, {L.str(class_name)}, List({items}), {L.str(expected)})"
