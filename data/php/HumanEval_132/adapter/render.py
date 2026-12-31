def render(case, args, expected):
    return "test_check(" + ", ".join([
        L.int(case),
        L.str(args[0]),
        L.bool(expected),
    ]) + ")"
