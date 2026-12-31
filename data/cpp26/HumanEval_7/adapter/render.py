def render(case, args, expected):
    def strings(items):
        return "std::vector<std::string>{" + ", ".join(L.str(s) for s in items) + "}"

    return "test_check({}, {}, {}, {})".format(
        case, strings(args[0]), L.str(args[1]), strings(expected)
    )
