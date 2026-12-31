def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.str(str(expected))]
    words.extend(L.int(x) for x in args[0])
    return " ".join(words)
