def render(case, args, expected) -> str:
    words = ["check", str(case), L.str(args[0])]
    words.extend(L.str(item) for item in expected)
    return " ".join(words)
