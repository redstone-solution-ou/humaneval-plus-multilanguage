def render(case, args, expected) -> str:
    return "test_check(" + ", ".join([
        L.int(case),
        L.str(args[0]),
        L.str(expected),
    ]) + ")"
