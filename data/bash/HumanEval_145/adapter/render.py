def render(case, args, expected) -> str:
    words = ["check", str(case)]
    words.extend(L.int(x) for x in args[0])
    words.append("--")
    words.extend(L.int(x) for x in expected)
    return " ".join(words)
