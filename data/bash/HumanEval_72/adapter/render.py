def render(case, args, expected) -> str:
    q, w = args
    words = ["check", L.int(case), "true" if expected else "false"]
    words.extend(L.int(x) for x in q)
    words.append(L.int(w))
    return " ".join(words)
