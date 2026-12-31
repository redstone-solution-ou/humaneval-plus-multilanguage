def render(case, args, expected):
    grid, capacity = args
    # The elements are int, so an int64 literal would be written as int(...) to
    # avoid any narrowing inside the braces.
    rows = ", ".join(
        "std::vector<int>{" + ", ".join("int(" + L.int(x) + ")" for x in row) + "}"
        for row in grid
    )
    return "test_check({}, std::vector<std::vector<int>>{{{}}}, {}, {})".format(
        case, rows, L.int(capacity), L.int(expected)
    )
