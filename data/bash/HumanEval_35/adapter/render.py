def render(case, args, expected) -> str:
    words = ["check", str(case), L.float(expected)]
    words.extend(L.float(x) for x in args[0])
    return " ".join(words)
