def render(case, args, expected) -> str:
    n, x, y = args
    words = ["check", str(case), L.int(n), L.int(x), L.int(y), L.int(expected)]
    return " ".join(words)
