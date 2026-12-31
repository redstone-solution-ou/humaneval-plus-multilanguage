def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, str):
            return L.str(value)
        if isinstance(value, float):
            return L.float(value)
        return L.int(value)

    words = ["check", str(case), "true" if expected else "false"]
    for key, value in args[0].items():
        words.append(L.str(key))
        words.append(scalar(value))
    return " ".join(words)
