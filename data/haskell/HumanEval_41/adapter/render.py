def render(case, args, expected) -> str:
    def integer(value):
        text = L.int(value)
        if text.startswith("-"):
            return "(" + text + ")"
        return text

    return "check " + " ".join([integer(case), integer(args[0]), integer(expected)])
