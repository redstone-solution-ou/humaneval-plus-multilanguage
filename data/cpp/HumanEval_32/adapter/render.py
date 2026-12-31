def render(case, args, expected) -> str:
    xs = ", ".join(L.double(x) for x in args[0])
    return f"test_check({case}, std::vector<double>{{{xs}}}, {L.double(expected)})"
