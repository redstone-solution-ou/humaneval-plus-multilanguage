def render(case, args, expected) -> str:
    def vec(values):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(v) for v in values) + "}"

    l1, l2 = args
    return f"test_check({case}, {vec(l1)}, {vec(l2)}, {vec(expected)})"
