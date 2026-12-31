def render(case, args, expected) -> str:
    def ints(values):
        return L.vector("Int64", [L.int(v) for v in values])

    return f"check({case}, {ints(args[0])}, {ints(expected)})"
