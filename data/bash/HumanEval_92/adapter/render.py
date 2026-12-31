def render(case, args, expected) -> str:
    def number(value):
        if isinstance(value, float):
            text = L.float(value)
            # Keep a float recognizable as a float: 3.0 is not the integer 3.
            if text.lstrip("-").isdigit():
                text += ".0"
            return text
        return L.int(value)

    words = ["check", str(case), "true" if expected else "false"]
    words.extend(number(value) for value in args)
    return " ".join(words)
