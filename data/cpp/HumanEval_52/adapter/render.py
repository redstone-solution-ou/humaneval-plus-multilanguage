def render(case, args, expected):
    numbers, threshold = args
    items = ", ".join(L.double(float(x)) for x in numbers)
    return (
        f"test_check({case}, std::vector<double>{{{items}}}, "
        f"{L.double(float(threshold))}, {L.bool(expected)})"
    )
