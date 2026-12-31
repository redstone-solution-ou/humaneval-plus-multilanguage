def render(case, args, expected):
    def vec(items):
        return "std::vector<std::int64_t>{" + ", ".join(L.int(x) for x in items) + "}"

    lst1, lst2 = args
    return f"test_check({case}, {vec(lst1)}, {vec(lst2)}, {L.str(expected)})"
