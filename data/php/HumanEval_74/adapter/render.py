def render(case, args, expected) -> str:
    def str_list(items):
        return "[" + ", ".join(L.str(item) for item in items) + "]"

    lst1, lst2 = args
    return "test_check({}, {}, {}, {})".format(
        L.int(case), str_list(lst1), str_list(lst2), str_list(expected)
    )
