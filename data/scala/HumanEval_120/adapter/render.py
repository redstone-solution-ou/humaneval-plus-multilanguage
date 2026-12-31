def render(case, args, expected) -> str:
    def longs(values):
        return "List(" + ", ".join(L.long(v) for v in values) + ")"

    arr, k = args
    return f"check({L.int(case)}, {longs(arr)}, {L.long(k)}, {longs(expected)})"
