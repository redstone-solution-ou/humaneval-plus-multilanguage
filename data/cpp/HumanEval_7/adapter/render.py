def render(case, args, expected) -> str:
    def strings(items):
        return "std::vector<std::string>{" + ", ".join(L.str(item) for item in items) + "}"

    return "test_check({}, {}, {}, {})".format(
        case, strings(args[0]), L.str(args[1]), strings(expected)
    )
