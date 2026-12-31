def render(case, args, expected) -> str:
    words = ["check", str(case), L.str(expected)]
    words.extend(L.str(s) for s in args[0])
    return " ".join(words)
