def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.int(expected)]
    for x in args[0]:
        words.append(L.float(x) if isinstance(x, float) else L.int(x))
    return " ".join(words)
