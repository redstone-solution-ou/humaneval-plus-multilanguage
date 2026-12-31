def render(case, args, expected) -> str:
    def word(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    kind = "float" if any(isinstance(v, float) for v in expected) else "int"
    words = ["check", str(case), kind]
    words += [word(v) for v in args[0]]
    words.append("--")
    words += [word(v) for v in expected]
    return " ".join(words)
