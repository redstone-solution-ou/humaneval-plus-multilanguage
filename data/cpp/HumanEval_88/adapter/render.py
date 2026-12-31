def render(case, args, expected) -> str:
    def vec(values):
        items = ", ".join(L.int(int(v)) for v in values)
        return "std::vector<std::int64_t>{" + items + "}"

    (array,) = args
    return f"test_check({case}, {vec(array)}, {vec(expected)})"
