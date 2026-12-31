def render(case, args, expected) -> str:
    def number(x):
        if isinstance(x, float):
            return L.float(x)
        return L.num(int(x))

    def row(items):
        return L.row([number(x) for x in items])

    return "check(%d, %s, %s)" % (case, row(args[0]), row(expected))
