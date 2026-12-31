def render(case, args, expected) -> str:
    words = ["check", L.int(case), "true" if expected else "false"]
    words.extend(L.int(int(x)) for x in args[0])
    return " ".join(words)
