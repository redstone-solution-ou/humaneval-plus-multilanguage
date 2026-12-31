def render(case, args, expected):
    return "check " + " ".join([
        L.int(case),
        "(" + L.str(args[0]) + ")",
        L.bool(expected),
    ])
