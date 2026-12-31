def render(case, args, expected) -> str:
    want = '"' + " ".join(L.int(v) for v in expected) + '"'
    words = ["check", str(case), want]
    words.extend(L.int(v) for v in args[0])
    return " ".join(words)
