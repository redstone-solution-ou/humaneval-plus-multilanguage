def render(case, args, expected) -> str:
    def longs(values):
        return "new long[] {" + ", ".join(L.long(v) for v in values) + "}"

    arr, k = args
    return f"check({case}, {longs(arr)}, {L.int(k)}, {longs(expected)})"
