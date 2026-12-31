def render(case, args, expected) -> str:
    def lit(value):
        text = L.int64(value)
        return "(" + text + ")" if text.startswith("-") else text

    a, b = args
    return "check " + str(case) + " " + lit(a) + " " + lit(b) + " " + lit(expected)
