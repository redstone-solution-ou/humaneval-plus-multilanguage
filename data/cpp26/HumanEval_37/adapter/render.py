def render(case, args, expected):
    values = args[0]
    is_float = any(isinstance(v, float) for v in list(values) + list(expected))
    elem = "double" if is_float else "std::int64_t"
    encode = L.double if is_float else L.int

    def vec(items):
        return "std::vector<" + elem + ">{" + ", ".join(encode(v) for v in items) + "}"

    return "test_check(" + str(case) + ", " + vec(values) + ", " + vec(expected) + ")"
