def render(case, args, expected) -> str:
    want = L.str("") if expected is None else L.int(expected)
    words = ["check", str(case), want]
    words.extend(L.int(x) for x in args[0])
    return " ".join(words)
