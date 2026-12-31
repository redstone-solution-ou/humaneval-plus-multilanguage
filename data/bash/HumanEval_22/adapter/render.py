def render(case, args, expected) -> str:
    import json

    def word(value):
        if type(value) is int:
            return L.int(value)
        # Any other value is one word that holds its JSON text.
        return L.str(json.dumps(value, ensure_ascii=False))

    words = ["check", str(case)]
    words += [L.int(v) for v in expected]
    words.append("--")
    words += [word(v) for v in args[0]]
    return " ".join(words)
