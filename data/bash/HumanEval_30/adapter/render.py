def render(case, args, expected) -> str:
    def num(v):
        return L.float(v) if isinstance(v, float) else L.int(int(v))

    words = ["check", str(case)]
    words += [num(v) for v in args[0]]
    words.append("--")
    words += [num(v) for v in expected]
    return " ".join(words)
