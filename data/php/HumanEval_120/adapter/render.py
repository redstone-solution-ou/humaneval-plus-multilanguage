def render(case, args, expected) -> str:
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    arr, k = args
    return "test_check({}, {}, {}, {})".format(
        L.int(case), int_list(arr), L.int(k), int_list(expected)
    )
