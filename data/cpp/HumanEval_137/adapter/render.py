def render(case, args, expected) -> str:
    def value(v):
        if isinstance(v, str):
            return "Value(" + L.str(v) + ")"
        if isinstance(v, float):
            return "Value(double(" + L.double(v) + "))"
        return "Value(std::int64_t(" + L.int(v) + "))"

    a, b = args
    if expected is None:
        want = L.nullopt()
    else:
        want = "std::optional<Value>(" + value(expected) + ")"
    return "test_check(" + str(case) + ", " + value(a) + ", " + value(b) + ", " + want + ")"
