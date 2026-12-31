def render(case, args, expected) -> str:
    def vec(items):
        return "std::vector<std::string>{" + ", ".join(L.str(x) for x in items) + "}"

    return f"test_check({case}, {vec(args[0])}, {vec(expected)})"
