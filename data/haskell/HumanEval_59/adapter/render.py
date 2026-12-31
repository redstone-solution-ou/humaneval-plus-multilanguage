def render(case, args, expected):
    def integer(value):
        text = L.int(value)
        return "(" + text + ")" if text.startswith("-") else text

    return "check " + " ".join([str(case), integer(args[0]), integer(expected)])
