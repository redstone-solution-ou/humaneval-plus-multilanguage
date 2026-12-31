def render(case, args, expected):
    def longs(values):
        return "listOf<Long>(" + ", ".join(L.long(v) for v in values) + ")"

    arr, k = args
    return f"check({L.int(case)}, {longs(arr)}, {L.long(k)}, {longs(expected)})"
