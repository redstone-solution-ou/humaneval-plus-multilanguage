def render(case, args, expected) -> str:
    text = args[0]
    if expected is None:
        want = L.none()
    else:
        want = "Some(" + L.str(expected) + ")"
    return "check(" + str(case) + ", " + L.str(text) + ", " + want + ")"
