def render(case, args, expected) -> str:
    words = ["check", str(case), L.str(args[0])]
    words.extend(L.int(v) for v in expected)
    return " ".join(words)
