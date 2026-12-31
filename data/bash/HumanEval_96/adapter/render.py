def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(args[0])]
    words.extend(L.int(p) for p in expected)
    return " ".join(words)
