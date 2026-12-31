def render(case, args, expected) -> str:
    def arg(value):
        text = L.int64(value)
        return "(" + text + ")" if text.startswith("-") else text

    return "check " + L.int(case) + " " + arg(args[0]) + " " + arg(expected)
