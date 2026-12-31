def render(case, args, expected) -> str:
    lst = args[0]
    words = ["check", str(case), L.int(len(lst))]
    words.extend(L.str(s) for s in lst)
    words.extend(L.str(s) for s in expected)
    return " ".join(words)
