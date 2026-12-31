def render(case, args, expected) -> str:
    def ints(values):
        return L.vector("Int64", [L.int(v) for v in values])

    arr, k = args
    return f"check({case}, {ints(arr)}, {L.int(k)}, {ints(expected)})"
