def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(args[0])]
    words.extend(L.int(x) for x in expected)
    return " ".join(words)
