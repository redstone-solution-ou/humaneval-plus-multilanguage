def render(case, args, expected):
    def row(values):
        return L.row([L.num(int(v)) for v in values])

    return f"check({L.num(case)}, {row(args[0])}, {row(expected)})"
