def render(case, args, expected):
    if isinstance(expected, (list, tuple)):
        want = "[" + ", ".join(L.str(word) for word in expected) + "]"
    else:
        want = L.int(expected)
    return "check(" + L.int(case) + ", " + L.str(args[0]) + ", " + want + ")"
