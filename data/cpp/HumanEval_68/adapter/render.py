def render(case, args, expected) -> str:
    def vec(values):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(v) for v in values) + "}"

    return f"test_check({case}, {vec(args[0])}, {vec(expected)})"
