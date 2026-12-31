def render(case, args, expected):
    lst = args[0]
    items = ", ".join(L.long(x) for x in lst)
    return f"check({L.int(case)}, listOf<Long>({items}), {L.long(expected)})"
