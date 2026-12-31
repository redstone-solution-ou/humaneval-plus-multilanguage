def render(case, args, expected):
    strings, substring = args

    def array(items):
        return L.array("const char *", [L.str(s) for s in items])

    return "test_check(%d, %s, %d, %s, %s, %d)" % (
        case,
        array(strings),
        len(strings),
        L.str(substring),
        array(expected),
        len(expected),
    )
