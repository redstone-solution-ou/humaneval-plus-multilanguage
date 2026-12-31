def render(case, args, expected) -> str:
    txt = args[0]
    if isinstance(expected, (list, tuple)):
        want = "[]string{" + ", ".join(L.str(w) for w in expected) + "}"
    else:
        want = "int(" + L.int(expected) + ")"
    return "check(t, " + L.int(case) + ", " + L.str(txt) + ", " + want + ")"
