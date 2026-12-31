def render(case, args, expected):
    def arg(value):
        text = L.int(value)
        return "(" + text + ")" if text.startswith("-") else text

    lst = "[" + ", ".join(L.int(x) for x in args[0]) + "]"
    return "check " + arg(case) + " " + lst + " " + arg(expected)
