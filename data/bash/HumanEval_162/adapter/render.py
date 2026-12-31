def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.str(args[0])]
    if expected is not None:
        words.append(L.str(expected))
    return " ".join(words)
