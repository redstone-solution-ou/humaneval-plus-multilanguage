def render(case, args, expected) -> str:
    if expected is None:
        words = [L.int(1), L.str("")]
    else:
        words = [L.int(0), L.str(expected)]
    words.extend(L.str(s) for s in args[0])
    return " ".join(["check", L.int(case)] + words)
