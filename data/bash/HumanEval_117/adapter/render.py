def render(case, args, expected) -> str:
    s, n = args
    words = ["check", L.int(case), L.str(s), L.int(n)]
    words.extend(L.str(word) for word in expected)
    return " ".join(words)
