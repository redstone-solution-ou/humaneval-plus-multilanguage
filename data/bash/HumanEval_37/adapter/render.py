def render(case, args, expected) -> str:
    words = ["check", str(case)]
    words += [L.float(x) for x in args[0]]
    words.append("--")
    words += [L.float(x) for x in expected]
    return " ".join(words)
