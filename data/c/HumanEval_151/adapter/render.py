def render(case, args, expected) -> str:
    lst = args[0]
    items = []
    for x in lst:
        if isinstance(x, float):
            items.append("{.kind = NUMBER_DOUBLE, .d = " + L.double(x) + "}")
        else:
            items.append("{.kind = NUMBER_INT, .i = " + L.int(int(x)) + "}")
    array = L.array("number_t", items)
    return f"test_check({case}, {array}, {len(lst)}, {L.int(expected)})"
