def render(case, args, expected) -> str:
    (lst,) = args
    words = ["check", L.int(case), L.int(expected)]
    words.extend(L.int(x) for x in lst)
    return " ".join(words)
