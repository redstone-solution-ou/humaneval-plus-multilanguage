def render(case, args, expected):
    def int_arg(value):
        text = L.int(value)
        if value < 0 and not text.startswith("("):
            return "(" + text + ")"
        return text

    nums = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "check " + int_arg(case) + " " + nums + " " + int_arg(expected)
