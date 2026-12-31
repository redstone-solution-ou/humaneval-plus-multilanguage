def render(case, args, expected) -> str:
    l1, l2 = args
    words = ["check", str(case)]
    words += [L.int(x) for x in l1]
    words.append("--")
    words += [L.int(x) for x in l2]
    words.append("--")
    words += [L.int(x) for x in expected]
    return " ".join(words)
