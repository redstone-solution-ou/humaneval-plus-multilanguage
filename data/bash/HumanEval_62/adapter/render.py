def render(case, args, expected) -> str:
    words = ["check", L.int(case)]
    words += [L.float(x) for x in args[0]]
    words.append("--")
    words += [L.float(x) for x in expected]
    return " ".join(words)
