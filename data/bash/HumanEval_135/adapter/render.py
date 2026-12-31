def render(case, args, expected) -> str:
    def number(value):
        return L.int(value) if isinstance(value, int) else L.float(value)

    words = ["check", str(case), L.int(expected)]
    words.extend(number(value) for value in args[0])
    return " ".join(words)
