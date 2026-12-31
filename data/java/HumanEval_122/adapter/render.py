def render(case, args, expected):
    arr, k = args
    items = ", ".join(L.long(x) for x in arr)
    return f"check({L.int(case)}, new long[] {{{items}}}, {L.long(k)}, {L.long(expected)})"
