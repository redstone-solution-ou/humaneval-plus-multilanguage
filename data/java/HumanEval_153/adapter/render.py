def render(case, args, expected):
    class_name, extensions = args
    items = ", ".join(L.str(e) for e in extensions)
    return f"check({case}, {L.str(class_name)}, List.of({items}), {L.str(expected)})"
