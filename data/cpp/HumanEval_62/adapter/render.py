def render(case, args, expected) -> str:
    def vec(values):
        return "std::vector<double>{" + ", ".join(L.double(v) for v in values) + "}"

    return f"test_check({case}, {vec(args[0])}, {vec(expected)})"
