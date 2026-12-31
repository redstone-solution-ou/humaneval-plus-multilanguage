def render(case, args, expected) -> str:
    text, substring = args
    return "check(" + ", ".join([
        L.int(case),
        L.str(text),
        L.str(substring),
        L.int(expected),
    ]) + ")"
