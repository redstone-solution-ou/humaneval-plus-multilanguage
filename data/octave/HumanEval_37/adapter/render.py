def render(case, args, expected) -> str:
    def scalar(value):
        if isinstance(value, int):
            return L.num(value)
        return L.float(value)

    def vector(values):
        return L.row([scalar(value) for value in values])

    return "check(%s, %s, %s)" % (L.num(case), vector(args[0]), vector(expected))
