def render(case, args, expected):
    def scalar(v):
        if isinstance(v, str):
            return L.str(v)
        if isinstance(v, float):
            return L.double(v)
        return L.int(v)

    items = ", ".join(
        "{Key{" + scalar(k) + "}, Value{" + scalar(v) + "}}"
        for k, v in args[0].items()
    )
    return (
        "test_check(" + str(case) + ", std::map<Key, Value>{" + items + "}, "
        + L.bool(expected) + ")"
    )
