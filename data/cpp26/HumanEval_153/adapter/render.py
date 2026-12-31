def render(case, args, expected):
    class_name, extensions = args
    items = ", ".join(L.str(e) for e in extensions)
    return "test_check(%d, %s, std::vector<std::string>{%s}, %s)" % (
        case,
        L.str(class_name),
        items,
        L.str(expected),
    )
