def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.str(args[0])]
    words.extend(L.str(group) for group in expected)
    return " ".join(words)
