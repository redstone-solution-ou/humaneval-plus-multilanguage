def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.str(args[0])]
    words.extend(L.str(w) for w in expected)
    return " ".join(words)
