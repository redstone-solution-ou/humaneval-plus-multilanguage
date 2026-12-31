def render(case, args, expected) -> str:
    strings = ", ".join(L.str(s) for s in args[0])
    if expected is None:
        result = L.none()
    else:
        result = "Some(" + L.str(expected) + ")"
    return f"check({case}, &[{strings}], {result})"
