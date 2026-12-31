def render(case, args, expected) -> str:
    arr, k = args
    items = ", ".join(L.int(x) for x in arr)
    return f"check(t, {L.int(case)}, []int{{{items}}}, {L.int(k)}, {L.int(expected)})"
