def render(case, args, expected) -> str:
    def vec(items):
        return L.vector("Int64", [L.int(v) for v in items])

    return f"check({case}, {vec(args[0])}, {vec(expected)})"
