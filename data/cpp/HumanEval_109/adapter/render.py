def render(case, args, expected) -> str:
    arr = "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in args[0]) + "}"
    return f"test_check({case}, {arr}, {L.bool(expected)})"
