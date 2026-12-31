def render(case, args, expected):
    q, w = args
    items = ", ".join(L.double(float(x)) for x in q)
    return (
        f"test_check({case}, std::vector<double>{{{items}}}, "
        f"{L.double(float(w))}, {L.bool(expected)})"
    )
