def render(case, args, expected) -> str:
    def integer(value):
        text = L.int(value)
        return text if text.startswith("(") else "(" + text + ")"

    return "check " + " ".join([integer(case), integer(args[0]), integer(expected)])
