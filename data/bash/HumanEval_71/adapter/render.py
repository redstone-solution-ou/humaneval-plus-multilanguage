def render(case, args, expected) -> str:
    words = ["check", L.int(case), L.float(expected)]
    words.extend(L.float(value) for value in args)
    return " ".join(words)
