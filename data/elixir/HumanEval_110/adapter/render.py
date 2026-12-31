def render(case, args, expected):
    def int_list(values):
        return "[" + ", ".join(L.int(v) for v in values) + "]"

    list1, list2 = args
    return "check(%s, %s, %s, %s)" % (
        L.int(case),
        int_list(list1),
        int_list(list2),
        L.str(expected),
    )
