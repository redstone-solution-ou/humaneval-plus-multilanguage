def render(case, args, expected):
    nums = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"test_check({case}, {nums}, {L.int(expected)})"
