def render(case, args, expected) -> str:
    words = ["check", str(case)]
    words += [L.int(v) for v in expected]
    words.append("--")
    words += [L.int(v) for v in args[0]]
    return " ".join(words)
