def render(case, args, expected) -> str:
    def vec(values):
        return L.vector("Int64", [L.int(v) for v in values])

    l1, l2 = args
    return f"check({case}, {vec(l1)}, {vec(l2)}, {vec(expected)})"
