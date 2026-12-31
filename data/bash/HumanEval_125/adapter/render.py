def render(case, args, expected) -> str:
    words = ["check", str(case), L.str(args[0])]
    if isinstance(expected, (list, tuple)):
        words.extend(L.str(w) for w in expected)
    else:
        words.append(L.int(expected))
    return " ".join(words)
