def render(case, args, expected) -> str:
    arr, k = args
    items = ", ".join(L.long(x) for x in arr)
    return f"check({L.int(case)}, listOf<Long>({items}), {L.long(k)}, {L.long(expected)})"
