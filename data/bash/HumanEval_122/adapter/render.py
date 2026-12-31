def render(case, args, expected) -> str:
    arr, k = args
    words = ["check", L.int(case), L.int(expected), L.int(k)]
    words.extend(L.int(x) for x in arr)
    return " ".join(words)
