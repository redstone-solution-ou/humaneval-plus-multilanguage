def render(case, args, expected) -> str:
    strings, prefix = args
    words = ["check", L.int(case), L.str(prefix), L.int(len(strings))]
    words.extend(L.str(s) for s in strings)
    words.extend(L.str(s) for s in expected)
    return " ".join(words)
