def render(case, args, expected) -> str:
    def lit(value):
        text = L.int64(value)
        return "(" + text + ")" if value < 0 else text

    return "check " + str(case) + " " + lit(args[0]) + " " + lit(expected)
