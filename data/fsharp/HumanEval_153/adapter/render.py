def render(case, args, expected) -> str:
    class_name, extensions = args
    items = "[" + "; ".join(L.str(e) for e in extensions) + "]"
    return f"check {case} {L.str(class_name)} {items} {L.str(expected)}"
