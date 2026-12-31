def render(case, args, expected) -> str:
    items = ", ".join(L.double(x) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{items}}}, {L.double(expected)})"
