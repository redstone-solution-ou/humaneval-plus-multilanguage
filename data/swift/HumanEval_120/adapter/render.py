def render(case, args, expected):
    def ints(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    arr, k = args
    return f"check({L.int(case)}, {ints(arr)}, {L.int(k)}, {ints(expected)})"
