def render(case, args, expected) -> str:
    words = ["check", L.int(case)]
    words.extend(L.int(a) for a in args)
    words.append(L.str(" ".join(str(v) for v in expected)))
    return " ".join(words)
