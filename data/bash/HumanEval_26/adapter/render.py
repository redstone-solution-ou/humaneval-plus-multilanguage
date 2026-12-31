def render(case, args, expected) -> str:
    words = ["check", str(case)]
    words += [L.int(x) for x in expected]
    words.append("--")
    words += [L.int(x) for x in args[0]]
    return " ".join(words)
