def render(case, args, expected) -> str:
    l, t = args
    items = ", ".join(L.double(float(x)) for x in l)
    return (
        f"test_check({case}, std::vector<double>{{{items}}}, "
        f"{L.double(float(t))}, {L.bool(expected)})"
    )
