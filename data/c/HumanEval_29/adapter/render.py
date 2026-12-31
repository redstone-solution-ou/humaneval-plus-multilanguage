def render(case, args, expected):
    strings, prefix = args

    def string_array(items):
        return L.array("const char *", [L.str(s) for s in items])

    return "test_check(%d, %s, %s, %s, %s, %s)" % (
        case,
        string_array(strings),
        L.int(len(strings)),
        L.str(prefix),
        string_array(expected),
        L.int(len(expected)),
    )
