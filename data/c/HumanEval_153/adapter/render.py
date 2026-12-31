def render(case, args, expected):
    class_name, extensions = args
    items = L.array("const char *", [L.str(e) for e in extensions])
    return f"test_check({case}, {L.str(class_name)}, {items}, {len(extensions)}, {L.str(expected)})"
