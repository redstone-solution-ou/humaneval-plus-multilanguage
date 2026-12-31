def render(case, args, expected) -> str:
    words = ["check", L.int(case)]
    words.extend(L.float(value) for value in args)
    words.append("true" if expected else "false")
    return " ".join(words)
