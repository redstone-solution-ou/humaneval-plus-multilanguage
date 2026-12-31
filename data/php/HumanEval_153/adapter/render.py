def render(case, args, expected) -> str:
    class_name, extensions = args
    items = ", ".join(L.str(e) for e in extensions)
    return (
        "test_check(" + L.int(case) + ", " + L.str(class_name)
        + ", [" + items + "], " + L.str(expected) + ")"
    )
