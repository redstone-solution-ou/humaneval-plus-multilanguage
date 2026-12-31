def render(case, args, expected):
    def integer(value):
        text = L.int(value)
        if value < 0 and not text.startswith("("):
            return "(" + text + ")"
        return text

    items = "[" + ", ".join(integer(v) for v in args[0]) + "]"
    return "check " + str(case) + " " + items + " " + integer(expected)
