def render(case, args, expected) -> str:
    string, substring = args
    return "test_check(" + ", ".join([
        L.int(case),
        L.str(string),
        L.str(substring),
        L.int(expected),
    ]) + ")"
