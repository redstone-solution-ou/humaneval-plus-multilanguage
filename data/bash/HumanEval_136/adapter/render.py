def render(case, args, expected) -> str:
    def opt(value):
        return L.str("none") if value is None else L.int(value)

    words = ["check", str(case)]
    words += [opt(v) for v in expected]
    words += [L.int(v) for v in args[0]]
    return " ".join(words)
