def render(case, args, expected):
    def interval(value):
        return "(interval_t){" + ", ".join(L.int(x) for x in value) + "}"

    return "test_check(%d, %s, %s, %s)" % (
        case,
        interval(args[0]),
        interval(args[1]),
        L.str(expected),
    )
