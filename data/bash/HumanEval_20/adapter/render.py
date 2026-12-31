def render(case, args, expected) -> str:
    words = ["check", L.int(case)]
    words.extend(L.float(x) for x in expected)
    words.extend(L.float(x) for x in args[0])
    return " ".join(words)
