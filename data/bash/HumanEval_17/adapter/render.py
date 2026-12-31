def render(case, args, expected) -> str:
    words = ["check", str(case), L.str(args[0])]
    words.extend(L.int(beat) for beat in expected)
    return " ".join(words)
