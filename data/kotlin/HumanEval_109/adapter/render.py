def render(case, args, expected):
    arr = args[0]
    items = ", ".join(L.long(x) for x in arr)
    return f"check({L.int(case)}, listOf({items}), {L.bool(expected)})"
