def render(case, args, expected):
    if isinstance(expected, (list, tuple)):
        want = "(Words " + L.list([L.str(w) for w in expected]) + ")"
    else:
        want = "(Count " + L.int(expected) + ")"
    return "check " + L.int(case) + " " + L.str(args[0]) + " " + want
