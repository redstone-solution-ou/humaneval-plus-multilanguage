def render(case, args, expected):
    def vec(values):
        return L.vector("Int64", [L.int(v) for v in values])

    return f"check({case}, {vec(args[0])}, {vec(expected)})"
