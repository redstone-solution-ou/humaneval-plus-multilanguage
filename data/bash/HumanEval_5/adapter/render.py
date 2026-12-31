def render(case, args, expected) -> str:
    numbers, delimiter = args
    words = ["check", str(case), L.int(delimiter)]
    words += [L.int(n) for n in numbers]
    words.append("--")
    words += [L.int(n) for n in expected]
    return " ".join(words)
