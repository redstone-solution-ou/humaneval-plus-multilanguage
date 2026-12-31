def render(case, args, expected):
    text = L.str(args[0])
    if expected is None:
        want = L.none()
    else:
        want = "Some(" + L.str(expected) + ")"
    return f"check({case}, {text}, {want})"
