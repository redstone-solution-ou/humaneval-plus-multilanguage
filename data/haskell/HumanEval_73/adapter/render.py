def render(case, args, expected):
    def int_arg(value):
        text = L.int(value)
        if text.startswith("-"):
            return "(" + text + ")"
        return text

    xs = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "check " + str(case) + " " + xs + " " + int_arg(expected)
