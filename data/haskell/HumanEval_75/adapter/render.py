def render(case, args, expected):
    def integer(value):
        text = L.int(value)
        return text if text.startswith("(") or value >= 0 else "(" + text + ")"

    return "check " + integer(case) + " " + integer(args[0]) + " " + L.bool(expected)
