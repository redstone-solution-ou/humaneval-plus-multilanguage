def render(case, args, expected):
    values = list(args[0]) + list(expected)
    if values and all(isinstance(v, str) for v in values):
        ctype, encode = "std::string", L.str
    elif all(isinstance(v, int) for v in values):
        ctype, encode = "std::int64_t", lambda v: L.int(v)
    else:
        ctype, encode = "double", lambda v: L.double(v)

    def vector(items):
        return "std::vector<" + ctype + ">{" + ", ".join(encode(v) for v in items) + "}"

    return f"test_check({case}, {vector(args[0])}, {vector(expected)})"
