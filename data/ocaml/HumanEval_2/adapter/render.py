def render(case, args, expected) -> str:
    def lit(value):
        return "(" + L.float(value) + ")"

    return "check " + str(case) + " " + lit(args[0]) + " " + lit(expected)
