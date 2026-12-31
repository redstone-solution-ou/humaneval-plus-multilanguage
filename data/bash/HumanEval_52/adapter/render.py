def render(case, args, expected) -> str:
    numbers, threshold = args

    def number(v):
        if isinstance(v, float):
            return L.float(v)
        return L.int(int(v))

    words = ["check", str(case), "true" if expected else "false", L.int(threshold)]
    words.extend(number(v) for v in numbers)
    return " ".join(words)
