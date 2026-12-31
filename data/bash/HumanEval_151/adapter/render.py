def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            word = L.float(value)
            # Keep a whole float distinct from an integer: 3.0, not 3.
            if word.lstrip("-").isdigit():
                word += ".0"
            return word
        return L.int(int(value))

    words = ["check", str(case), L.int(int(expected))]
    words.extend(number(value) for value in args[0])
    return " ".join(words)
