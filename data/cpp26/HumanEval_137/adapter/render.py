def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "Value{" + L.str(v) + "}"
        if isinstance(v, float):
            return "Value{" + L.double(v) + "}"
        return "Value{static_cast<std::int64_t>(" + L.int(v) + ")}"

    a, b = args
    want = L.nullopt() if expected is None else value(expected)
    return f"test_check({case}, {value(a)}, {value(b)}, {want})"
