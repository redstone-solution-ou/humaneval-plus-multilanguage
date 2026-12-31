def render(case, args, expected) -> str:
    def strings(items):
        return "std::vector<std::string>{" + ", ".join(L.str(s) for s in items) + "}"

    lst1, lst2 = args
    return f"test_check({case}, {strings(lst1)}, {strings(lst2)}, {strings(expected)})"
