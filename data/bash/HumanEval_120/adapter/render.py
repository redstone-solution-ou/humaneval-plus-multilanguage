def render(case, args, expected) -> str:
    arr, k = args
    want = '"' + " ".join(L.int(x) for x in expected) + '"'
    words = ["check", str(case), want, L.int(k)]
    words.extend(L.int(x) for x in arr)
    return " ".join(words)
