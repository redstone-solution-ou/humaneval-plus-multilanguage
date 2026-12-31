def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(len(expected))]
    words.extend(L.str(w) for w in expected)
    words.extend(L.str(w) for w in args[0])
    return " ".join(words)
