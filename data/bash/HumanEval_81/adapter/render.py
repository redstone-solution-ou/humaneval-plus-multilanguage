def render(case, args, expected) -> str:
    words = ["check", str(case)]
    for g in args[0]:
        words.append(L.int(g) if isinstance(g, int) else L.float(g))
    words.append("--")
    for s in expected:
        words.append(L.str(s))
    return " ".join(words)
