def render(case, args, expected) -> str:
    lst, x = args

    def word(items):
        return '"' + " ".join(L.int(v) for v in items) + '"'

    words = ["check", str(case)]
    words += [word(pair) for pair in expected]
    words.append("--")
    words += [word(row) for row in lst]
    words.append(L.int(x))
    return " ".join(words)
