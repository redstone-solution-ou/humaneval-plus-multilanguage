def render(case, args, expected):
    def number(v):
        if isinstance(v, float):
            return L.double(v)
        return "std::int64_t{" + L.int(int(v)) + "}"

    items = ", ".join(number(v) for v in args[0])
    return "test_check(%d, std::vector<Number>{%s}, %s)" % (case, items, L.int(int(expected)))
