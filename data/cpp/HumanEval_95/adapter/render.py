def render(case, args, expected):
    def value(v):
        if isinstance(v, str):
            return "test_value(" + L.str(v) + ")"
        if isinstance(v, float):
            return "test_value(" + L.double(v) + ")"
        return "test_value(std::int64_t(" + L.int(v) + "))"

    items = ", ".join("{" + L.str(k) + ", " + value(v) + "}" for k, v in args[0].items())
    return "test_check(" + str(case) + ", test_map{" + items + "}, " + L.bool(expected) + ")"
