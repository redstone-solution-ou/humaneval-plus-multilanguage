def render(case, args, expected):
    def strings(values):
        items = [L.str(v) for v in values]
        return L.array("const char *", items) + ", " + str(len(items))

    lst1, lst2 = args
    return "test_check(%d, %s, %s, %s)" % (
        case,
        strings(lst1),
        strings(lst2),
        strings(expected),
    )
