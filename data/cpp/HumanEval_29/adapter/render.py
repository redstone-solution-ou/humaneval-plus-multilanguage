def render(case, args, expected) -> str:
    def strings(items):
        return "std::vector<std::string>{" + ", ".join(L.str(s) for s in items) + "}"

    return f"test_check({case}, {strings(args[0])}, {L.str(args[1])}, {strings(expected)})"
