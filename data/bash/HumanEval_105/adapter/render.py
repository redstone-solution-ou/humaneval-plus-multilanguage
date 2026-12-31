def render(case, args, expected) -> str:
    words = ["check", str(case), str(len(expected))]
    words.extend(L.str(s) for s in expected)
    words.extend(L.int(n) for n in args[0])
    return " ".join(words)
