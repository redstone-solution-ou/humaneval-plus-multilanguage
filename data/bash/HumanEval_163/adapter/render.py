def render(case, args, expected) -> str:
    a, b = args
    words = ["check", str(case), L.int(a), L.int(b)]
    words.extend(L.int(x) for x in expected)
    return " ".join(words)
