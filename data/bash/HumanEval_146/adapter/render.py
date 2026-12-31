def render(case, args, expected) -> str:
    words = ["check", str(case), L.int(expected)]
    words.extend(L.int(n) for n in args[0])
    return " ".join(words)
