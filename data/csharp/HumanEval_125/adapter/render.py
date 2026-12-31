def render(case, args, expected) -> str:
    txt = L.str(args[0])
    if isinstance(expected, (list, tuple)):
        items = ", ".join(L.str(s) for s in expected)
        want = "new string[] { " + items + " }"
    else:
        want = L.long(expected)
    return f"Check({case}, {txt}, {want})"
