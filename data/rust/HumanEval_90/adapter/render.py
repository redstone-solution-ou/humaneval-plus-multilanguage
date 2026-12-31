def render(case, args, expected) -> str:
    items = ", ".join(L.int(x) for x in args[0])
    if expected is None:
        want = "None"
    else:
        want = "Some(" + L.int(expected) + ")"
    return f"check({case}, &[{items}], {want})"
