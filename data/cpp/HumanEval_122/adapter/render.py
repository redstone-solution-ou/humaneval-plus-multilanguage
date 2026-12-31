def render(case, args, expected) -> str:
    arr, k = args
    items = ", ".join(L.int(x) for x in arr)
    return f"test_check({case}, std::vector<std::int64_t>{{{items}}}, {L.int(k)}, {L.int(expected)})"
