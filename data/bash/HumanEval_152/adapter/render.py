def render(case, args, expected) -> str:
    game, guess = args
    words = ["check", str(case), L.str(" ".join(L.int(v) for v in expected))]
    words.extend(L.int(v) for v in game)
    words.extend(L.int(v) for v in guess)
    return " ".join(words)
