def render(case, args, expected) -> str:
    words = ["check", str(case), "true" if expected else "false"]
    words.extend(L.int(op) for op in args[0])
    return " ".join(words)
