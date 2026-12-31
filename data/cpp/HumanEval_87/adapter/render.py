def render(case, args, expected) -> str:
    lst, x = args
    row_type = "std::vector<std::int64_t>"
    pair_type = "std::pair<std::int64_t, std::int64_t>"
    rows = ", ".join(
        row_type + "{" + ", ".join(L.int(v) for v in row) + "}" for row in lst
    )
    pairs = ", ".join(
        pair_type + "{" + ", ".join(L.int(v) for v in pair) + "}" for pair in expected
    )
    return (
        "test_check(" + str(case)
        + ", std::vector<" + row_type + ">{" + rows + "}, "
        + L.int(x)
        + ", std::vector<" + pair_type + ">{" + pairs + "})"
    )
