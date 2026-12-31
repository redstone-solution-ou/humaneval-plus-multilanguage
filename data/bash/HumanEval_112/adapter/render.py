def render(case, args, expected) -> str:
    s, c = args
    text, flag = expected
    words = [
        "check",
        L.int(case),
        L.str(s),
        L.str(c),
        L.str(text),
        "true" if flag else "false",
    ]
    return " ".join(words)
