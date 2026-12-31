def render(case, args, expected):
    if isinstance(expected, (list, tuple)):
        want = "(Words [" + ", ".join(L.str(w) for w in expected) + "])"
    else:
        want = "(OddCount (" + L.int(expected) + "))"
    return "check " + str(case) + " (" + L.str(args[0]) + ") " + want
