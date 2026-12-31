def render(case, args, expected) -> str:
    def vec(values):
        return L.vector("Int64", [L.int(v) for v in values])

    return f"check({L.int(case)}, {vec(args[0])}, {vec(expected)})"
