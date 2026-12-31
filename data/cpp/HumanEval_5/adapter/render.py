def render(case, args, expected) -> str:
    def vec(values):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(v) for v in values) + "}"

    numbers, delimiter = args
    return f"test_check({case}, {vec(numbers)}, {L.int(delimiter)}, {vec(expected)})"
