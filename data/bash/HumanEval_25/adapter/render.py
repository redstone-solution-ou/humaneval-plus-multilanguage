def render(case, args, expected) -> str:
    words = ["check", str(case), L.int(args[0])]
    words.extend(L.int(factor) for factor in expected)
    return " ".join(words)
