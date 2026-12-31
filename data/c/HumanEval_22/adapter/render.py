def render(case, args, expected):
    def value(v):
        if v is None:
            return "test_null()"
        if isinstance(v, bool):
            return "test_bool(" + L.bool(v) + ")"
        if isinstance(v, int):
            return "test_int(" + L.int(v) + ")"
        if isinstance(v, float):
            return "test_double(" + L.double(v) + ")"
        if isinstance(v, str):
            return "test_str(" + L.str(v) + ")"
        if isinstance(v, (list, tuple)):
            items = L.array("value_t", [value(x) for x in v])
            return "test_list(" + items + ", " + str(len(v)) + ")"
        if isinstance(v, dict):
            entries = L.array(
                "value_entry_t",
                ["{" + value(k) + ", " + value(x) + "}" for k, x in v.items()],
            )
            return "test_dict(" + entries + ", " + str(len(v)) + ")"
        raise TypeError("unsupported value: " + repr(v))

    values = args[0]
    return "test_check({}, {}, {}, {}, {})".format(
        case,
        L.array("value_t", [value(x) for x in values]),
        len(values),
        L.array("int64_t", [L.int(x) for x in expected]),
        len(expected),
    )
