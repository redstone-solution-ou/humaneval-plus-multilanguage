def render(case, args, expected) -> str:
    strings = args[0]
    words = ["check", L.int(case), L.str(expected)]
    words.extend(L.str(s) for s in strings)
    return " ".join(words)
