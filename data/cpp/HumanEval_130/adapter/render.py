def render(case, args, expected) -> str:
    n = L.int(args[0])
    items = ", ".join(L.double(value) for value in expected)
    return f"test_check({case}, {n}, std::vector<double>{{{items}}})"
