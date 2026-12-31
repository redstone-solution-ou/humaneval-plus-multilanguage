def render(case, args, expected) -> str:
    arr = ", ".join(L.double(x) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{arr}}}, {L.int(expected)})"
